import sys
import os
import random
from PyQt6.QtWidgets import QDialog
from .ast_nodes import Node, NodeType
from .values import Variable, Number, String, List, Function, SymbolTable

# Interpreter class
class Interpreter:
    def __init__(self, symbol_table=None):
        self.global_symbol_table = symbol_table or SymbolTable()
        self.current_symbol_table = self.global_symbol_table
        self.return_value = None
        self.output_text = ""
        self.cwd = ""
        self.recursion_depth = 0
        self.max_recursion_depth = 1000

        # Initialize global variables
        self._init_globals()

    def _init_globals(self):
        """Initialize global variables like TRUE, FALSE, OS, etc."""
        self.global_symbol_table.set("TRUE", Variable(1.0))
        self.global_symbol_table.set("FALSE", Variable(0.0))

        # Set OS: 0=Windows, 1=Mac, 2=Linux, 3=Unix, 4=Posix
        if sys.platform.startswith('win'):
            self.global_symbol_table.set("OS", Variable(0.0))
        elif sys.platform.startswith('darwin'):
            self.global_symbol_table.set("OS", Variable(1.0))
        elif sys.platform.startswith('linux'):
            self.global_symbol_table.set("OS", Variable(2.0))
        elif sys.platform.startswith(('freebsd', 'netbsd', 'openbsd')):
            self.global_symbol_table.set("OS", Variable(3.0))
        elif os.name == 'posix':
            self.global_symbol_table.set("OS", Variable(4.0))

    def interpret(self, node):
        """Interpret an AST node and return the result"""
        self.output_text = ""
        return self.visit(node)

    def visit(self, node):
        """Visit a node and call the appropriate method based on node type"""
        method_name = f'visit_{node.type.name.lower()}'
        method = getattr(self, method_name, self.no_visit_method)
        return method(node)

    def no_visit_method(self, node):
        """Called when there's no method for the node type"""
        raise Exception(f"No visit_{node.type.name.lower()} method defined")

    def visit_null(self, node):
        """Visit a null node, which represents nothing"""
        return Variable()

    def visit_number(self, node):
        """Visit a number node"""
        return Variable(node.value)

    def visit_string(self, node):
        """Visit a string node"""
        return Variable(node.name)

    def visit_boolean(self, node):
        """Visit a boolean node"""
        # Store boolean values as numbers but display them as TRUE/FALSE
        value = 1.0 if node.name == 'TRUE' else 0.0
        var = Variable(value)
        # Add a special flag to indicate this is a boolean
        var.is_boolean = True
        var.boolean_name = node.name
        return var

    def visit_list(self, node):
        """Visit a list node"""
        elements = []
        for element_node in node.nodes:
            elements.append(self.visit(element_node))

        return Variable(elements)

    def visit_var_access(self, node):
        """Visit a variable access node"""
        var_name = node.name

        if not self.current_symbol_table.has(var_name):
            raise Exception(f"Variable '{var_name}' not defined")

        return self.current_symbol_table.get(var_name)

    def visit_var_assign(self, node):
        """Visit a variable assignment node"""
        var_name = node.name
        value = self.visit(node.nodes[0])

        self.current_symbol_table.set(var_name, value)
        return value

    def visit_add(self, node):
        """Visit an addition node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])
        
        # Ensure both operands are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)

        # Handle different type combinations
        if left.type == "number" and right.type == "number":
            # For numeric addition, make sure we extract the numeric values properly
            # This is critical for recursive function results
            left_value = left.value.value if hasattr(left.value, 'value') else 0
            right_value = right.value.value if hasattr(right.value, 'value') else 0
            return Variable(left_value + right_value)
        elif left.type == "string" and right.type == "string":
            return Variable(left.value.value + right.value.value)
        elif left.type == "list" and right.type == "list":
            return Variable(left.value.values + right.value.values)
        else:
            # Convert to string for mixed types
            return Variable(str(left) + str(right))

    def visit_subtract(self, node):
        """Visit a subtraction node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("Cannot subtract non-number values")

        return Variable(left.value.value - right.value.value)

    def visit_concat(self, node):
        """Visit a string concatenation node (&)"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        # Ensure both operands are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)

        # Convert both operands to strings and concatenate
        left_str = str(left)
        right_str = str(right)

        return Variable(left_str + right_str)

    def visit_multiply(self, node):
        """Visit a multiplication node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        # Handle different type combinations
        if left.type == "number" and right.type == "number":
            return Variable(left.value.value * right.value.value)
        elif left.type == "string" and right.type == "number":
            # Repeat string
            return Variable(left.value.value * int(right.value.value))
        elif left.type == "number" and right.type == "string":
            # Repeat string
            return Variable(right.value.value * int(left.value.value))
        elif left.type == "list" and right.type == "number":
            # Repeat list
            return Variable(left.value.values * int(right.value.value))
        else:
            raise Exception("Invalid operands for multiplication")

    def visit_divide(self, node):
        """Visit a division node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("Cannot divide non-number values")

        if right.value.value == 0:
            raise Exception("Division by zero")

        return Variable(left.value.value / right.value.value)

    def visit_power(self, node):
        """Visit a power node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("Cannot perform power operation on non-number values")

        return Variable(left.value.value ** right.value.value)

    def visit_modulo(self, node):
        """Visit a modulo node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("Cannot perform modulo operation on non-number values")

        if right.value.value == 0:
            raise Exception("Modulo by zero")

        return Variable(left.value.value % right.value.value)

    def visit_int_divide(self, node):
        """Visit an integer division node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("Cannot perform integer division on non-number values")

        if right.value.value == 0:
            raise Exception("Division by zero")

        return Variable(int(left.value.value // right.value.value))

    def visit_remainder(self, node):
        """Visit a remainder node (REM operation)"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("Cannot perform remainder operation on non-number values")

        if right.value.value == 0:
            raise Exception("Remainder by zero")

        return Variable(left.value.value % right.value.value)

    def visit_plus(self, node):
        """Visit a unary plus node"""
        value = self.visit(node.nodes[0])

        if value.type != "number":
            raise Exception("Cannot apply unary plus to non-number value")

        return value  # No change needed for unary plus

    def visit_minus(self, node):
        """Visit a unary minus node"""
        value = self.visit(node.nodes[0])

        if value.type != "number":
            raise Exception("Cannot apply unary minus to non-number value")

        return Variable(-value.value.value)

    def visit_ee(self, node):
        """Visit an equals equals node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])
        
        # Ensure both are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)
        
        # Special case for equality comparison
        if left.type == "number" and right.type == "number":
            # Extract the actual numeric values for comparison
            left_value = left.value.value if hasattr(left.value, 'value') else 0
            right_value = right.value.value if hasattr(right.value, 'value') else 0
            is_equal = left_value == right_value
        elif left.type == "string" and right.type == "string":
            left_value = left.value.value if hasattr(left.value, 'value') else ""
            right_value = right.value.value if hasattr(right.value, 'value') else ""
            is_equal = left_value == right_value
        else:
            # Different types are never equal
            is_equal = False

        result = Variable(1.0 if is_equal else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if is_equal else "FALSE"
        return result

    def visit_ne(self, node):
        """Visit a not equals node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])
        
        # Ensure both are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)
        
        # Special case for inequality comparison
        if left.type == "number" and right.type == "number":
            left_value = left.value.value if hasattr(left.value, 'value') else 0
            right_value = right.value.value if hasattr(right.value, 'value') else 0
            is_not_equal = left_value != right_value
        elif left.type == "string" and right.type == "string":
            left_value = left.value.value if hasattr(left.value, 'value') else ""
            right_value = right.value.value if hasattr(right.value, 'value') else ""
            is_not_equal = left_value != right_value
        else:
            # Different types are always not equal
            is_not_equal = True

        result = Variable(1.0 if is_not_equal else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if is_not_equal else "FALSE"
        return result

    def visit_lt(self, node):
        """Visit a less than node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])
        
        # Ensure both are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)

        # Handle different type combinations with proper value extraction
        if left.type == "number" and right.type == "number":
            # Extract the actual numeric values for comparison
            left_value = left.value.value if hasattr(left.value, 'value') else 0
            right_value = right.value.value if hasattr(right.value, 'value') else 0
            is_less_than = left_value < right_value
        elif left.type == "string" and right.type == "string":
            left_value = left.value.value if hasattr(left.value, 'value') else ""
            right_value = right.value.value if hasattr(right.value, 'value') else ""
            is_less_than = left_value < right_value
        else:
            raise Exception("Cannot compare different types")

        result = Variable(1.0 if is_less_than else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if is_less_than else "FALSE"
        return result

    def visit_gt(self, node):
        """Visit a greater than node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])
        
        # Ensure both are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)

        # Handle different type combinations with proper value extraction
        if left.type == "number" and right.type == "number":
            # Extract the actual numeric values for comparison
            left_value = left.value.value if hasattr(left.value, 'value') else 0
            right_value = right.value.value if hasattr(right.value, 'value') else 0
            is_greater_than = left_value > right_value
        elif left.type == "string" and right.type == "string":
            left_value = left.value.value if hasattr(left.value, 'value') else ""
            right_value = right.value.value if hasattr(right.value, 'value') else ""
            is_greater_than = left_value > right_value
        else:
            raise Exception("Cannot compare different types")

        result = Variable(1.0 if is_greater_than else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if is_greater_than else "FALSE"
        return result

    def visit_lte(self, node):
        """Visit a less than or equal node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])
        
        # Ensure both are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)

        # Handle different type combinations with proper value extraction
        if left.type == "number" and right.type == "number":
            # Extract the actual numeric values for comparison
            left_value = left.value.value if hasattr(left.value, 'value') else 0
            right_value = right.value.value if hasattr(right.value, 'value') else 0
            is_less_than_or_equal = left_value <= right_value
        elif left.type == "string" and right.type == "string":
            left_value = left.value.value if hasattr(left.value, 'value') else ""
            right_value = right.value.value if hasattr(right.value, 'value') else ""
            is_less_than_or_equal = left_value <= right_value
        else:
            raise Exception("Cannot compare different types")

        result = Variable(1.0 if is_less_than_or_equal else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if is_less_than_or_equal else "FALSE"
        return result

    def visit_gte(self, node):
        """Visit a greater than or equal node"""
        left = self.visit(node.nodes[0])
        right = self.visit(node.nodes[1])
        
        # Ensure both are Variable instances
        if not isinstance(left, Variable):
            left = Variable(left)
        if not isinstance(right, Variable):
            right = Variable(right)

        # Handle different type combinations with proper value extraction
        if left.type == "number" and right.type == "number":
            # Extract the actual numeric values for comparison
            left_value = left.value.value if hasattr(left.value, 'value') else 0
            right_value = right.value.value if hasattr(right.value, 'value') else 0
            is_greater_than_or_equal = left_value >= right_value
        elif left.type == "string" and right.type == "string":
            left_value = left.value.value if hasattr(left.value, 'value') else ""
            right_value = right.value.value if hasattr(right.value, 'value') else ""
            is_greater_than_or_equal = left_value >= right_value
        else:
            raise Exception("Cannot compare different types")

        result = Variable(1.0 if is_greater_than_or_equal else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if is_greater_than_or_equal else "FALSE"
        return result

    def visit_and(self, node):
        """Visit an AND node"""
        left = self.visit(node.nodes[0])

        # Short circuit evaluation
        if left.type == "number" and left.value.value == 0:
            result = Variable(0.0)
            result.is_boolean = True
            result.boolean_name = "FALSE"
            return result

        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("AND operation requires number operands")

        result = Variable(1.0 if left.value.value != 0 and right.value.value != 0 else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if result.value.value == 1.0 else "FALSE"
        return result

    def visit_or(self, node):
        """Visit an OR node"""
        left = self.visit(node.nodes[0])

        # Short circuit evaluation
        if left.type == "number" and left.value.value != 0:
            result = Variable(1.0)
            result.is_boolean = True
            result.boolean_name = "TRUE"
            return result

        right = self.visit(node.nodes[1])

        if left.type != "number" or right.type != "number":
            raise Exception("OR operation requires number operands")

        result = Variable(1.0 if left.value.value != 0 or right.value.value != 0 else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if result.value.value == 1.0 else "FALSE"
        return result

    def visit_not(self, node):
        """Visit a NOT node"""
        value = self.visit(node.nodes[0])

        if value.type != "number":
            raise Exception("NOT operation requires a number operand")

        result = Variable(1.0 if value.value.value == 0 else 0.0)
        result.is_boolean = True
        result.boolean_name = "TRUE" if result.value.value == 1.0 else "FALSE"
        return result

    def visit_if(self, node):
        """Visit an IF node"""
        condition = self.visit(node.nodes[0])

        if condition.type != "number":
            raise Exception("IF condition must evaluate to a number")

        if condition.value.value != 0:
            return self.visit(node.nodes[1])  # Execute the if block

        return Variable()  # Return nothing if condition is false

    def visit_if_else(self, node):
        """Visit an IF-ELSE node"""
        condition = self.visit(node.nodes[0])

        if condition.type != "number":
            raise Exception("IF condition must evaluate to a number")

        if condition.value.value != 0:
            return self.visit(node.nodes[1])  # Execute the if block
        else:
            return self.visit(node.nodes[2])  # Execute the else block

    def visit_for(self, node):
        """Visit a FOR loop node"""
        var_name = node.name
        start_val = self.visit(node.nodes[0])
        end_val = self.visit(node.nodes[1])
        step_val = self.visit(node.nodes[2])
        body = node.nodes[3]

        if start_val.type != "number" or end_val.type != "number" or step_val.type != "number":
            raise Exception("FOR loop values must be numbers")

        self.current_symbol_table.set(var_name, start_val)
        last_value = Variable()

        # Different loop behavior based on step direction
        if step_val.value.value >= 0:
            while self.current_symbol_table.get(var_name).value.value <= end_val.value.value:
                last_value = self.visit(body)

                # Check if a return was requested
                if self.return_value is not None:
                    return self.return_value

                # Increment counter
                current_val = self.current_symbol_table.get(var_name).value.value
                self.current_symbol_table.set(var_name,
                                            Variable(current_val + step_val.value.value))
        else:
            while self.current_symbol_table.get(var_name).value.value >= end_val.value.value:
                last_value = self.visit(body)

                # Check if a return was requested
                if self.return_value is not None:
                    return self.return_value

                # Decrement counter
                current_val = self.current_symbol_table.get(var_name).value.value
                self.current_symbol_table.set(var_name,
                                            Variable(current_val + step_val.value.value))

        return last_value

    def visit_while(self, node):
        """Visit a WHILE loop node"""
        condition = node.nodes[0]
        body = node.nodes[1]
        last_value = Variable()

        while True:
            cond_value = self.visit(condition)

            if cond_value.type != "number":
                raise Exception("WHILE condition must evaluate to a number")

            if cond_value.value.value == 0:
                break

            last_value = self.visit(body)

            # Check if a return was requested
            if self.return_value is not None:
                return self.return_value

        return last_value

    def visit_block(self, node):
        """Visit a block of code"""
        last_value = Variable()

        for statement in node.nodes:
            last_value = self.visit(statement)

            # Check if a return was requested
            if self.return_value is not None:
                return self.return_value

        return last_value

    def visit_def(self, node):
        """Visit a function definition node"""
        func_name = node.name
        function = Function(func_name, node.nodes[0], node.nodes[1], node.nodes[2])
        self.current_symbol_table.set(func_name, Variable(function))
        return Variable(function)

    def visit_function_call(self, node):
        """Visit a function call node"""
        func_name = node.name

        # Check for built-in functions first
        if func_name in ['sizeof', 'LENGTH', 'MID', 'LCASE', 'UCASE', 'VAL', 'STR', 'RND', 'RAND', 'toNum', 'min', 'max', 'append']:
            return self.handle_builtin_function(func_name, node)

        # Check recursion depth
        if self.recursion_depth >= self.max_recursion_depth:
            # Raise an exception instead of silently returning a value
            # This prevents silent infinite recursion issues
            raise Exception(f"Maximum recursion depth exceeded ({self.max_recursion_depth})")

        if not self.current_symbol_table.has(func_name):
            raise Exception(f"Function '{func_name}' not defined")

        function_var = self.current_symbol_table.get(func_name)

        if function_var.type != "function":
            raise Exception(f"'{func_name}' is not a function")

        function = function_var.value

        # Evaluate function arguments in the current scope
        # It's important to do this before creating the new scope
        arg_values = []
        if node.nodes:
            for arg_node in node.nodes:
                arg_values.append(self.visit(arg_node))

        # Increment recursion depth before executing function body
        self.recursion_depth += 1

        try:
            # Create a new completely independent symbol table for this function call
            # Unlike before, we create a child table of the current table to preserve scope chain
            function_symbol_table = self.current_symbol_table.create_child_table()
            
            # Add the function itself to the new symbol table to enable recursion
            function_symbol_table.set(func_name, function_var)

            # Process and set arguments in the function's symbol table
            if function.args_node:
                arg_nodes = function.args_node.nodes

                if len(arg_nodes) != len(arg_values):
                    raise Exception(f"Function '{func_name}' expects {len(arg_nodes)} arguments, got {len(arg_values)}")

                for i, arg_node in enumerate(arg_nodes):
                    arg_name = arg_node.name
                    # All parameters are passed by value (BYVAL) - the natural pseudocode behavior
                    # Create new copies to prevent side effects
                    function_symbol_table.set(arg_name, arg_values[i].copy() if hasattr(arg_values[i], 'copy') else arg_values[i])

            # Save current state
            old_symbol_table = self.current_symbol_table
            old_return_value = self.return_value
            
            # Switch context to the function's environment
            self.current_symbol_table = function_symbol_table
            self.return_value = None

            # Execute the function body
            body_result = self.visit(function.body_node)
            
            # Determine the return value
            if self.return_value is not None:
                # An explicit RETURN statement was executed
                return_value = self.return_value
            else:
                # No explicit RETURN, use the function's return expression
                return_value = self.visit(function.return_node)

            # Restore the original context
            self.current_symbol_table = old_symbol_table
            
            # Reset return value properly
            # This fix is crucial for recursive functions like Fibonacci
            # We only want to preserve return values for the immediate caller
            self.return_value = old_return_value

            return return_value
        finally:
            # Always decrement recursion depth
            self.recursion_depth -= 1

    def handle_builtin_function(self, func_name, node):
        """Handle built-in functions like sizeof, toNum, min, max"""
        # Evaluate function arguments
        arg_values = []
        if node.nodes:
            for arg_node in node.nodes:
                arg_values.append(self.visit(arg_node))

        if func_name == 'sizeof':
            if len(arg_values) != 1:
                raise Exception(f"sizeof() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type == "string":
                return Variable(len(str(arg.value)))
            elif arg.type == "list":
                return Variable(len(arg.value.values))
            else:
                raise Exception(f"sizeof() not supported for type {arg.type}")

        elif func_name == 'LENGTH':
            if len(arg_values) != 1:
                raise Exception(f"LENGTH() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type == "string":
                return Variable(len(str(arg.value)))
            else:
                raise Exception(f"LENGTH() only supports strings, got {arg.type}")

        elif func_name == 'MID':
            if len(arg_values) != 3:
                raise Exception(f"MID() expects 3 arguments, got {len(arg_values)}")

            string_arg = arg_values[0]
            start_arg = arg_values[1]
            length_arg = arg_values[2]

            if string_arg.type != "string":
                raise Exception(f"MID() first argument must be a string, got {string_arg.type}")
            if start_arg.type != "number":
                raise Exception(f"MID() second argument must be a number, got {start_arg.type}")
            if length_arg.type != "number":
                raise Exception(f"MID() third argument must be a number, got {length_arg.type}")

            string_val = str(string_arg.value)
            start_pos = int(start_arg.value.value) - 1  # Convert to 0-based indexing
            length = int(length_arg.value.value)

            # Bounds checking
            if start_pos < 0:
                start_pos = 0
            if start_pos >= len(string_val):
                return Variable("")

            end_pos = start_pos + length
            if end_pos > len(string_val):
                end_pos = len(string_val)

            result = string_val[start_pos:end_pos]
            return Variable(result)

        elif func_name == 'LCASE':
            if len(arg_values) != 1:
                raise Exception(f"LCASE() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type == "string":
                char_val = str(arg.value)
                return Variable(char_val.lower())
            else:
                raise Exception(f"LCASE() only supports strings/characters, got {arg.type}")

        elif func_name == 'UCASE':
            if len(arg_values) != 1:
                raise Exception(f"UCASE() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type == "string":
                char_val = str(arg.value)
                return Variable(char_val.upper())
            else:
                raise Exception(f"UCASE() only supports strings/characters, got {arg.type}")

        elif func_name == 'VAL':
            if len(arg_values) != 1:
                raise Exception(f"VAL() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type == "string":
                string_val = str(arg.value).strip()
                try:
                    # Try to convert to number - preserve INTEGER vs REAL distinction
                    if '.' in string_val or 'e' in string_val.lower() or 'E' in string_val:
                        # Contains decimal point or scientific notation -> REAL
                        return Variable(float(string_val))
                    else:
                        # No decimal point -> INTEGER
                        return Variable(int(string_val))
                except ValueError:
                    raise Exception(f"VAL() cannot convert '{string_val}' to a number")
            else:
                raise Exception(f"VAL() only supports strings, got {arg.type}")

        elif func_name == 'STR':
            if len(arg_values) != 1:
                raise Exception(f"STR() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type == "number":
                # Convert number to string, preserving INTEGER vs REAL format
                num_val = arg.value.value
                if isinstance(num_val, int):
                    # INTEGER -> string without decimal point
                    return Variable(str(num_val))
                elif isinstance(num_val, float) and num_val.is_integer():
                    # Float that represents an integer -> show as integer
                    return Variable(str(int(num_val)))
                else:
                    # REAL -> string with decimal representation
                    return Variable(str(num_val))
            else:
                raise Exception(f"STR() only supports numbers, got {arg.type}")

        elif func_name == 'RND':
            if len(arg_values) != 0:
                raise Exception(f"RND() expects 0 arguments, got {len(arg_values)}")

            # Return a random REAL number between 0.0 and 1.0
            return Variable(random.random())

        elif func_name == 'RAND':
            if len(arg_values) != 1:
                raise Exception(f"RAND() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type == "number":
                max_val = int(arg.value.value)
                if max_val <= 0:
                    raise Exception(f"RAND() argument must be positive, got {max_val}")

                # Return a random INTEGER between 0 and max_val-1
                return Variable(random.randint(0, max_val - 1))
            else:
                raise Exception(f"RAND() only supports numbers, got {arg.type}")

        elif func_name == 'toNum':
            if len(arg_values) != 1:
                raise Exception(f"toNum() expects 1 argument, got {len(arg_values)}")

            arg = arg_values[0]
            try:
                if arg.type == "string":
                    # Try to convert string to number
                    num_str = str(arg.value)
                    if '.' in num_str:
                        return Variable(float(num_str))
                    else:
                        return Variable(int(num_str))
                elif arg.type == "number":
                    return arg  # Already a number
                else:
                    raise Exception(f"Cannot convert {arg.type} to number")
            except ValueError:
                raise Exception(f"Cannot convert '{arg.value}' to number")

        elif func_name == 'min':
            if len(arg_values) != 1:
                raise Exception(f"min() expects 1 argument (list), got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type != "list":
                raise Exception(f"min() expects a list, got {arg.type}")

            values = arg.value.values
            if not values:
                raise Exception("min() called on empty list")

            min_val = values[0]
            for val in values[1:]:
                if val.type == "number" and min_val.type == "number":
                    if val.value.value < min_val.value.value:
                        min_val = val
                else:
                    raise Exception("min() requires all list elements to be numbers")

            return min_val

        elif func_name == 'max':
            if len(arg_values) != 1:
                raise Exception(f"max() expects 1 argument (list), got {len(arg_values)}")

            arg = arg_values[0]
            if arg.type != "list":
                raise Exception(f"max() expects a list, got {arg.type}")

            values = arg.value.values
            if not values:
                raise Exception("max() called on empty list")

            max_val = values[0]
            for val in values[1:]:
                if val.type == "number" and max_val.type == "number":
                    if val.value.value > max_val.value.value:
                        max_val = val
                else:
                    raise Exception("max() requires all list elements to be numbers")

            return max_val

        elif func_name == 'append':
            if len(arg_values) != 2:
                raise Exception(f"append() expects 2 arguments (list, item), got {len(arg_values)}")

            list_arg = arg_values[0]
            item_arg = arg_values[1]

            if list_arg.type != "list":
                raise Exception(f"append() expects a list as first argument, got {list_arg.type}")

            # Add the item to the list
            list_arg.value.values.append(item_arg)

            # Return the modified list
            return list_arg

        else:
            raise Exception(f"Unknown built-in function: {func_name}")

    def visit_print(self, node):
        """Visit a PRINT node"""
        values = []

        for arg_node in node.nodes:
            value = self.visit(arg_node)
            values.append(str(value))

        output = " ".join(values)
        self.output_text += output + "\n"
        return Variable()

    def visit_input(self, node):
        """Visit an INPUT node"""
        # This will be overridden by the GUI component
        # Default implementation for testing
        var_name = node.name

        # Check if this is array access
        if hasattr(node, 'nodes') and node.nodes:
            # This is array access: INPUT arr[index]
            result = input(f"Enter value for {var_name}[...]: ")

            # INPUT always returns string data - it's the programmer's responsibility
            # to convert to other types using conversion functions if needed
            value = Variable(result)

            # Handle array assignment
            if not self.current_symbol_table.has(var_name):
                raise Exception(f"Array '{var_name}' not defined")

            array_var = self.current_symbol_table.get(var_name)

            if array_var.type != "list":
                raise Exception(f"'{var_name}' is not an array")

            # Get the array data
            array_data = array_var.value.values

            # Calculate the index
            if len(node.nodes) == 1:
                # One-dimensional array
                index_val = self.visit(node.nodes[0])
                if index_val.type != "number":
                    raise Exception("Array index must be a number")

                user_index = int(index_val.value.value)

                # Handle array bounds if available
                if hasattr(array_var, 'array_start') and hasattr(array_var, 'array_end'):
                    array_start = array_var.array_start
                    array_end = array_var.array_end

                    if user_index < array_start or user_index > array_end:
                        raise Exception(f"Array index {user_index} out of bounds (valid range: {array_start}:{array_end})")

                    # Convert to 0-based indexing
                    index = user_index - array_start
                else:
                    # Fallback to old behavior (1-based indexing)
                    index = user_index - 1

                    if index < 0 or index >= len(array_data):
                        raise Exception(f"Array index {user_index} out of bounds")

                # Assign the input value to the array element
                array_data[index] = value

            elif len(node.nodes) == 2:
                # Two-dimensional array
                row_val = self.visit(node.nodes[0])
                col_val = self.visit(node.nodes[1])

                if row_val.type != "number" or col_val.type != "number":
                    raise Exception("Array indices must be numbers")

                row = int(row_val.value.value) - 1  # Convert to 0-based indexing
                col = int(col_val.value.value) - 1

                if row < 0 or row >= len(array_data):
                    raise Exception(f"Array row index {row + 1} out of bounds")

                if not isinstance(array_data[row], Variable) or array_data[row].type != "list":
                    raise Exception("Invalid 2D array structure")

                row_data = array_data[row].value.values

                if col < 0 or col >= len(row_data):
                    raise Exception(f"Array column index {col + 1} out of bounds")

                # Assign the input value to the array element
                row_data[col] = value

            else:
                raise Exception("Arrays with more than 2 dimensions not supported")

            return value
        else:
            # Simple variable INPUT
            result = input(f"Enter value for {var_name}: ")

            # INPUT always returns string data - it's the programmer's responsibility
            # to convert to other types using conversion functions if needed
            value = Variable(result)

            # Store the input value in the variable
            self.current_symbol_table.set(var_name, value)

            return value



    def visit_include(self, node):
        """Visit an INCLUDE node"""
        from .lexer import Lexer
        from .parser import Parser

        filename = node.name
        file_content = None
        error_message = ""

        # Paths to try in order:
        # 1. Absolute path if provided
        # 2. Relative to current working directory

        # Check if the path is absolute
        if os.path.isabs(filename):
            try:
                with open(filename, 'r') as file:
                    file_content = file.read()
            except Exception as e:
                error_message = f"Error reading file '{filename}': {str(e)}"
        else:
            # Try relative to current directory
            try:
                local_path = os.path.join(self.cwd, filename)
                with open(local_path, 'r') as file:
                    file_content = file.read()
            except Exception as local_error:
                error_message = f"Could not find '{filename}' in current directory: {str(local_error)}"

        if file_content is None:
            raise Exception(error_message)

        # Tokenize the included file
        lexer = Lexer(file_content)
        tokens = lexer.generate_tokens()

        # Parse the tokens
        parser = Parser(tokens)
        included_ast = parser.parse()

        # Execute the included code
        return self.visit(included_ast)

    def visit_return(self, node):
        """Visit a RETURN node"""
        # Evaluate the return expression
        return_value = self.visit(node.nodes[0])
        
        # Make sure we have a Variable instance
        if not isinstance(return_value, Variable):
            return_value = Variable(return_value)
            
        # Store the return value in this instance
        # This will be checked by the function_call visitor
        self.return_value = return_value
        
        # Return the value directly as well, to support implicit returns
        return return_value

    def visit_case(self, node):
        """Visit a CASE node"""
        var_name = node.name

        # Get the value of the variable
        if not self.current_symbol_table.has(var_name):
            raise Exception(f"Variable '{var_name}' not defined")

        var_value = self.current_symbol_table.get(var_name)

        # Evaluate each case item in order
        for case_item in node.nodes:
            if case_item.type == NodeType.CASE_OTHERWISE:
                return self.visit(case_item)

            # Get the case values (now stored in a list node)
            values_node = case_item.nodes[0]

            # Check each value in the case
            for case_value_node in values_node.nodes:
                if hasattr(case_value_node, 'is_range') and case_value_node.is_range:
                    # This is a range: value1 TO value2
                    start_value = self.visit(case_value_node.nodes[0])
                    end_value = self.visit(case_value_node.nodes[1])

                    # Check if value is in the range
                    if start_value.type != "number" or end_value.type != "number" or var_value.type != "number":
                        raise Exception("Range values must be numbers")

                    if (var_value.value.value >= start_value.value.value and
                        var_value.value.value <= end_value.value.value):
                        # Execute the statements for this case
                        last_value = Variable()
                        for statement in case_item.nodes[1:]:
                            last_value = self.visit(statement)
                        return last_value
                else:
                    # Simple value comparison
                    case_value = self.visit(case_value_node)

                    if var_value == case_value:
                        # Execute the statements for this case
                        last_value = Variable()
                        for statement in case_item.nodes[1:]:
                            last_value = self.visit(statement)
                        return last_value

        # If no cases matched and there's no OTHERWISE clause, return an empty value
        return Variable()

    def visit_case_item(self, node):
        """Visit a CASE_ITEM node"""
        # This should not be directly visited, as the CASE node handles it
        raise Exception("CASE_ITEM should not be directly visited")

    def visit_case_otherwise(self, node):
        """Visit a CASE_OTHERWISE node"""
        # Execute all statements in the OTHERWISE clause
        last_value = Variable()
        for statement in node.nodes:
            last_value = self.visit(statement)
        return last_value

    def visit_repeat_until(self, node):
        """Visit a REPEAT-UNTIL loop node"""
        body = node.nodes[0]
        condition = node.nodes[1]
        last_value = Variable()

        while True:
            # First execute the body
            last_value = self.visit(body)

            # Check if a return was requested
            if self.return_value is not None:
                return self.return_value

            # Then check the condition
            cond_value = self.visit(condition)

            if cond_value.type != "number":
                raise Exception("UNTIL condition must evaluate to a number")

            # If condition is true, exit the loop
            if cond_value.value.value != 0:
                break

        return last_value

    def visit_declare(self, node):
        """Visit a DECLARE node"""
        var_name = node.name
        type_node = node.nodes[0]
        type_name = type_node.name

        # Initialize the variable based on its type
        if type_name == "INTEGER":
            self.current_symbol_table.set(var_name, Variable(0))
        elif type_name == "REAL":
            self.current_symbol_table.set(var_name, Variable(0.0))
        elif type_name == "STRING":
            self.current_symbol_table.set(var_name, Variable(""))
        elif type_name == "BOOLEAN":
            self.current_symbol_table.set(var_name, Variable(0))  # False
        elif type_name == "CHAR":
            self.current_symbol_table.set(var_name, Variable(""))  # Empty char
        elif type_name == "DATE":
            self.current_symbol_table.set(var_name, Variable("01/01/2000"))  # Default date
        elif type_name.startswith("ARRAY"):
            # Parse array declaration: ARRAY[0:6] OF REAL or ARRAY[1:3, 1:3] OF INTEGER
            # Extract dimensions and element type from the type string
            import re

            # Parse the array type string
            match = re.match(r'ARRAY\[(.*?)\]\s+OF\s+(\w+)', type_name)
            if not match:
                # Fallback to empty list if parsing fails
                self.current_symbol_table.set(var_name, Variable([]))
                return Variable()

            dimensions_str = match.group(1)
            element_type = match.group(2)

            # Parse dimensions (e.g., "0:6" or "1:3, 1:3")
            dimension_ranges = []
            for dim_str in dimensions_str.split(','):
                dim_str = dim_str.strip()
                if ':' in dim_str:
                    start_str, end_str = dim_str.split(':')
                    try:
                        # Handle both integer and floating point numbers
                        start = int(float(start_str.strip()))
                        end = int(float(end_str.strip()))
                        dimension_ranges.append((start, end))
                    except ValueError:
                        # If parsing fails, use default range
                        dimension_ranges.append((0, 10))
                else:
                    # Single number, assume 0-based
                    try:
                        size = int(float(dim_str.strip()))
                        dimension_ranges.append((0, size))
                    except ValueError:
                        dimension_ranges.append((0, 10))

            # Create the array with proper dimensions
            if len(dimension_ranges) == 1:
                # One-dimensional array
                start, end = dimension_ranges[0]
                size = end - start + 1

                # Initialize with appropriate default values based on element type
                if element_type in ["INTEGER", "REAL"]:
                    default_value = Variable(0.0 if element_type == "REAL" else 0)
                elif element_type == "STRING":
                    default_value = Variable("")
                elif element_type == "BOOLEAN":
                    default_value = Variable(0)  # False
                else:
                    default_value = Variable(0)

                # Create array with proper size
                array_data = [default_value for _ in range(size)]
                array_var = Variable(array_data)

                # Store array bounds information for proper indexing
                array_var.array_start = start
                array_var.array_end = end

                self.current_symbol_table.set(var_name, array_var)

            elif len(dimension_ranges) == 2:
                # Two-dimensional array
                start1, end1 = dimension_ranges[0]
                start2, end2 = dimension_ranges[1]
                size1 = end1 - start1 + 1
                size2 = end2 - start2 + 1

                # Initialize with appropriate default values
                if element_type in ["INTEGER", "REAL"]:
                    default_value = Variable(0.0 if element_type == "REAL" else 0)
                elif element_type == "STRING":
                    default_value = Variable("")
                elif element_type == "BOOLEAN":
                    default_value = Variable(0)  # False
                else:
                    default_value = Variable(0)

                # Create 2D array
                array_data = []
                for i in range(size1):
                    row = [default_value for _ in range(size2)]
                    array_data.append(Variable(row))

                array_var = Variable(array_data)

                # Store array bounds information
                array_var.array_start = (start1, start2)
                array_var.array_end = (end1, end2)

                self.current_symbol_table.set(var_name, array_var)
            else:
                # More than 2 dimensions not supported, fallback to empty list
                self.current_symbol_table.set(var_name, Variable([]))
        else:
            # For user-defined types, initialize as empty
            self.current_symbol_table.set(var_name, Variable())

        return Variable()

    def visit_constant(self, node):
        """Visit a CONSTANT declaration node"""
        const_name = node.name
        value_expr = node.nodes[0]

        # Evaluate the constant value
        const_value = self.visit(value_expr)

        # Store the constant (mark it as constant by storing in a special way)
        # For now, just store it like a regular variable
        # TODO: Could add read-only protection later
        self.current_symbol_table.set(const_name, const_value)

        return const_value

    def visit_array_access(self, node):
        """Visit an array access node"""
        var_name = node.name

        if not self.current_symbol_table.has(var_name):
            raise Exception(f"Array '{var_name}' not defined")

        array_var = self.current_symbol_table.get(var_name)

        # Support both arrays (lists) and string indexing
        if array_var.type == "string":
            # Handle string indexing
            if len(node.nodes) != 1:
                raise Exception("String indexing only supports one dimension")

            index_val = self.visit(node.nodes[0])
            if index_val.type != "number":
                raise Exception("String index must be a number")

            index = int(index_val.value.value) - 1  # Convert to 0-based indexing
            string_value = str(array_var.value)

            if index < 0 or index >= len(string_value):
                raise Exception(f"String index {index + 1} out of bounds")

            return Variable(string_value[index])

        elif array_var.type != "list":
            raise Exception(f"'{var_name}' is not an array or string")

        # Get the array data
        array_data = array_var.value.values

        # Calculate the index
        if len(node.nodes) == 1:
            # One-dimensional array
            index_val = self.visit(node.nodes[0])
            if index_val.type != "number":
                raise Exception("Array index must be a number")

            user_index = int(index_val.value.value)

            # Handle array bounds if available
            if hasattr(array_var, 'array_start') and hasattr(array_var, 'array_end'):
                array_start = array_var.array_start
                array_end = array_var.array_end

                if user_index < array_start or user_index > array_end:
                    raise Exception(f"Array index {user_index} out of bounds (valid range: {array_start}:{array_end})")

                # Convert to 0-based indexing
                index = user_index - array_start
            else:
                # Fallback to old behavior (1-based indexing)
                index = user_index - 1
                if index < 0 or index >= len(array_data):
                    raise Exception(f"Array index {user_index} out of bounds")

            return array_data[index]

        elif len(node.nodes) == 2:
            # Two-dimensional array
            row_val = self.visit(node.nodes[0])
            col_val = self.visit(node.nodes[1])

            if row_val.type != "number" or col_val.type != "number":
                raise Exception("Array indices must be numbers")

            row = int(row_val.value.value) - 1  # Convert to 0-based indexing
            col = int(col_val.value.value) - 1

            if row < 0 or row >= len(array_data):
                raise Exception(f"Array row index {row + 1} out of bounds")

            if not isinstance(array_data[row], Variable) or array_data[row].type != "list":
                raise Exception("Invalid 2D array structure")

            row_data = array_data[row].value.values

            if col < 0 or col >= len(row_data):
                raise Exception(f"Array column index {col + 1} out of bounds")

            return row_data[col]

        else:
            raise Exception("Arrays with more than 2 dimensions not supported")

    def visit_array_assign(self, node):
        """Visit an array assignment node"""
        var_name = node.name

        if not self.current_symbol_table.has(var_name):
            raise Exception(f"Array '{var_name}' not defined")

        array_var = self.current_symbol_table.get(var_name)

        if array_var.type != "list":
            raise Exception(f"'{var_name}' is not an array")

        # Get the array data
        array_data = array_var.value.values

        # Get the value to assign (last node)
        value = self.visit(node.nodes[-1])

        # Calculate the index
        if len(node.nodes) == 2:  # 1 index + 1 value
            # One-dimensional array
            index_val = self.visit(node.nodes[0])
            if index_val.type != "number":
                raise Exception("Array index must be a number")

            user_index = int(index_val.value.value)

            # Handle array bounds if available
            if hasattr(array_var, 'array_start') and hasattr(array_var, 'array_end'):
                array_start = array_var.array_start
                array_end = array_var.array_end

                if user_index < array_start or user_index > array_end:
                    raise Exception(f"Array index {user_index} out of bounds (valid range: {array_start}:{array_end})")

                # Convert to 0-based indexing
                index = user_index - array_start
            else:
                # Fallback to old behavior (1-based indexing)
                index = user_index - 1

                # Expand array if necessary
                while index >= len(array_data):
                    array_data.append(Variable(0))

                if index < 0:
                    raise Exception(f"Array index {user_index} out of bounds")

            array_data[index] = value

        elif len(node.nodes) == 3:  # 2 indices + 1 value
            # Two-dimensional array
            row_val = self.visit(node.nodes[0])
            col_val = self.visit(node.nodes[1])

            if row_val.type != "number" or col_val.type != "number":
                raise Exception("Array indices must be numbers")

            row = int(row_val.value.value) - 1  # Convert to 0-based indexing
            col = int(col_val.value.value) - 1

            # Expand array if necessary
            while row >= len(array_data):
                array_data.append(Variable([]))

            if row < 0:
                raise Exception(f"Array row index {row + 1} out of bounds")

            # Ensure the row is a list
            if array_data[row].type != "list":
                array_data[row] = Variable([])

            row_data = array_data[row].value.values

            # Expand row if necessary
            while col >= len(row_data):
                row_data.append(Variable(0))

            if col < 0:
                raise Exception(f"Array column index {col + 1} out of bounds")

            row_data[col] = value

        else:
            raise Exception("Arrays with more than 2 dimensions not supported")

        return value
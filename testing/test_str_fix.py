#!/usr/bin/env python3
"""
Test the STR function fix for integer formatting
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_str_function():
    code = '''
    DECLARE int_num : INTEGER
    DECLARE real_num : REAL
    DECLARE whole_real : REAL
    
    int_num ← 42
    real_num ← 3.14159
    whole_real ← 100.0
    
    OUTPUT "Integer 42 as string:", STR(int_num)
    OUTPUT "Real 3.14159 as string:", STR(real_num)
    OUTPUT "Whole real 100.0 as string:", STR(whole_real)
    
    // Test with calculations
    OUTPUT "Calculation result:", STR(int_num * 2)
    OUTPUT "Real calculation:", STR(real_num * 2)
    '''
    
    print("Testing STR() function formatting:")
    print("=" * 40)
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        
        print("Output:")
        print(output)
        
        # Check if integers are formatted correctly (no .0)
        if "42.0" in output:
            print("\n❌ FAIL - Integers still showing as floats")
        elif "42" in output and "100" in output:
            print("\n✅ PASS - Integers formatted correctly")
        else:
            print("\n❓ UNCLEAR - Check output manually")
            
    except Exception as e:
        print(f"❌ ERROR: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    test_str_function()

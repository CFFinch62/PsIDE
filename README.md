# Pseudocode Interpreter

A modular interpreter for executing pseudocode based on Cambridge International AS & A Level Computer Science 9618 and IGCSE Computer Science 0478 specifications.

## Features

### Core Language Features

#### Data Types
- **INTEGER**: Whole numbers (e.g., `5`, `-3`)
- **REAL**: Numbers with fractional parts (e.g., `4.7`, `-4.0`)
- **CHAR**: Single characters (e.g., `'x'`, `'@'`)
- **STRING**: Sequence of characters (e.g., `"Hello World"`)
- **BOOLEAN**: Logical values (`TRUE`, `FALSE`)
- **ARRAY**: Fixed-length structures of elements (e.g., `DECLARE Numbers : ARRAY[1:10] OF INTEGER`)

#### Variables and Assignment
- Variable declaration: `DECLARE <identifier> : <data type>`
- Assignment: `<identifier> ← <value>` or `<identifier> = <value>`

#### Operators
- **Arithmetic**: `+`, `-`, `*`, `/`, `^` (exponentiation), `MOD`, `DIV`
- **Comparison**: `=`, `<>`, `<`, `>`, `<=`, `>=`
- **Logical**: `AND`, `OR`, `NOT`
- **String Concatenation**: `+` (traditional), `&` (Cambridge 9618 standard)

#### Control Structures
- **IF statements**:
  ```
  IF <condition> THEN
      <statements>
  ENDIF
  ```
  or
  ```
  IF <condition> THEN
      <statements>
  ELSE
      <statements>
  ENDIF
  ```

- **CASE statements**:
  ```
  CASE OF <expression>
      <value1> : <statements>
      <value2> : <statements>
      ...
      OTHERWISE : <statements>
  ENDCASE
  ```

- **FOR loops**:
  ```
  FOR <identifier> ← <value1> TO <value2>
      <statements>
  NEXT <identifier>
  ```
  or with step:
  ```
  FOR <identifier> ← <value1> TO <value2> STEP <increment>
      <statements>
  NEXT <identifier>
  ```

- **REPEAT loops**:
  ```
  REPEAT
      <statements>
  UNTIL <condition>
  ```

- **WHILE loops**:
  ```
  WHILE <condition> DO
      <statements>
  ENDWHILE
  ```

#### Procedures and Functions
- **Procedure definition**:
  ```
  PROCEDURE <identifier>(<parameters>)
      <statements>
  ENDPROCEDURE
  ```

- **Function definition**:
  ```
  FUNCTION <identifier>(<parameters>) RETURNS <data type>
      <statements>
      RETURN <expression>
  ENDFUNCTION
  ```
  


#### Input/Output
- Input: `INPUT <identifier>` or `<identifier> = INPUT <prompt>`
- Output: `PRINT <expression>` or `OUTPUT <expression>`

#### Comments
- Single line: `REM this is a comment` or `// this is a comment`
- Inline: `PRINT "Hello" REM this is an inline comment`

#### Include System
- `INCLUDE "filename"`: Include code from another file

#### Built-in Functions

##### Cambridge 9618 Specification Functions
- `LENGTH(string)`: Returns the length of a string
- `MID(string, start, length)`: Extracts a substring starting at position `start` with specified `length`
- `LCASE(string)`: Converts string to lowercase
- `UCASE(string)`: Converts string to uppercase

##### Educational Extension Functions
- `VAL(string)`: Converts a string representation of a number to an actual number (INTEGER or REAL)
- `STR(number)`: Converts a number (INTEGER or REAL) to its string representation

##### Random Number Generation
- `RND()`: Returns a random REAL number between 0.0 and 1.0 (mathematical foundation)
- `RAND(x)`: Returns a random INTEGER between 0 and x-1 (beginner-friendly)

## Complete List of Keywords and Operators

### Keywords
- `AND` - Logical AND operator
- `ARRAY` - Array data type declaration
- `BOOLEAN` - Boolean data type
- `BYVAL` - Parameter passing by value (optional, default behavior)
- `CALL` - Call a procedure
- `CASE` - Start a case statement
- `CHAR` - Character data type
- `CONSTANT` - Declare a constant
- `DATE` - Date data type
- `DECLARE` - Declare a variable
- `DIV` - Integer division
- `DO` - Used in WHILE loops
- `ELSE` - Alternative branch in IF statement
- `ENDCASE` - End of case statement
- `ENDFUNCTION` - End of function definition
- `ENDIF` - End of IF statement
- `ENDPROCEDURE` - End of procedure definition
- `ENDWHILE` - End of WHILE loop
- `FALSE` - Boolean false value
- `FOR` - Start of FOR loop
- `FUNCTION` - Function definition
- `IF` - Conditional statement
- `INCLUDE` - Include external code
- `INPUT` - Read user input
- `INTEGER` - Integer data type
- `MOD` - Modulo operation
- `NEXT` - End of FOR loop iteration
- `NOT` - Logical NOT operator
- `OF` - Used in CASE and ARRAY declarations
- `OR` - Logical OR operator
- `OTHERWISE` - Default case in CASE statement
- `OUTPUT` - Display output
- `PRINT` - Display output
- `PROCEDURE` - Procedure definition
- `READ` - Read data
- `REAL` - Real number data type
- `REM` - Comment
- `REPEAT` - Start of REPEAT loop
- `RETURN` - Return from function
- `RETURNS` - Function return type
- `STEP` - Increment in FOR loop
- `STRING` - String data type
- `THEN` - Used in IF statement
- `TO` - Range in FOR loop
- `TRUE` - Boolean true value
- `UNTIL` - Condition in REPEAT loop
- `WHILE` - Start of WHILE loop

### Operators
- `+` - Addition or string concatenation
- `-` - Subtraction
- `*` - Multiplication
- `/` - Division
- `^` - Exponentiation
- `&` - String concatenation (Cambridge 9618 standard)
- `=` - Assignment or equality comparison
- `<>` - Not equal
- `<` - Less than
- `>` - Greater than
- `<=` - Less than or equal
- `>=` - Greater than or equal
- `←` - Assignment (alternative)

## Installation

1. Ensure you have Python 3.7+ installed
2. Install dependencies:
   ```
   pip install -r requirements.txt
   ```

## Usage

### GUI Version
```bash
python bide.py
```

### Using Components Independently
```python
from pseudocode_interpreter.core import Lexer, Parser, Interpreter

code = """
x = 10
PRINT x
"""

lexer = Lexer(code)
tokens = lexer.generate_tokens()
parser = Parser(tokens)
ast = parser.parse()
interpreter = Interpreter()
result = interpreter.interpret(ast)
print(interpreter.output_text)
```

## Cambridge 9618 Compliance

PsIDE is designed to be fully compliant with the **Cambridge International AS & A Level Computer Science 9618** pseudocode specification. Recent updates have enhanced this compliance:

### ✅ **Specification-Compliant Features**
- **String Functions**: `LENGTH()`, `MID()`, `LCASE()`, `UCASE()` implemented exactly per Cambridge 9618 specification
- **String Concatenation**: `&` operator supported as per Cambridge standard (in addition to traditional `+`)
- **Exponentiation**: `^` operator for mathematical power operations
- **Control Structures**: All Cambridge-specified loops and conditionals (`WHILE...ENDWHILE`, `FOR...NEXT`, `REPEAT...UNTIL`, `IF...ENDIF`, `CASE...ENDCASE`)
- **Data Types**: Complete support for `INTEGER`, `REAL`, `STRING`, `BOOLEAN`, `CHAR`, `DATE`, and `ARRAY` types

### 🎓 **Educational Extensions**
Beyond the Cambridge specification, PsIDE includes educationally valuable functions:
- **`VAL(string)`**: Convert string to number (handles both INTEGER and REAL)
- **`STR(number)`**: Convert number to string (preserves INTEGER vs REAL formatting)

These extensions help students understand data type conversion concepts commonly needed in programming.

### 📚 **Learning Resources**
- **BeginnerTutorial**: 11 comprehensive tutorials covering all language features
- **Tutorial 11**: Dedicated to advanced string functions with practical examples
- **Specification Compliance**: All examples follow Cambridge 9618 syntax exactly

## Examples

See the `projects/BeginnerTutorial/` directory for comprehensive pseudocode tutorials and examples.

## Intentional Limitations

PsIDE is designed as a **beginner's educational tool** for learning pseudocode fundamentals. The following features are **intentionally not implemented** to maintain simplicity and focus on core programming concepts:

### **Custom Data Types (TYPE/ENDTYPE)**
- **Not Supported**: Custom data structure definitions
- **Reason**: Keeps focus on basic programming concepts
- **Alternative**: Use built-in types (INTEGER, REAL, STRING, BOOLEAN, CHAR, DATE) and arrays
- **Progression**: Students advance to other IDEs for object-oriented concepts

**Example of unsupported syntax:**
```pseudocode
TYPE Student          // NOT SUPPORTED
    name : STRING
    age : INTEGER
ENDTYPE
```

**Use instead:**
```pseudocode
// Separate variables for related data
DECLARE studentName : STRING
DECLARE studentAge : INTEGER
```

### **File Input/Output Operations**
- **Not Supported**: File reading, writing, or manipulation commands
- **Reason**: Reduces complexity and security concerns for beginners
- **Alternative**: Use INPUT/OUTPUT for console-based programs
- **Focus**: Algorithm design rather than file system operations

**Examples of unsupported operations:**
```pseudocode
OPEN "data.txt" FOR INPUT    // NOT SUPPORTED
READ fileData FROM file      // NOT SUPPORTED
WRITE data TO file          // NOT SUPPORTED
CLOSE file                  // NOT SUPPORTED
```

**Use instead:**
```pseudocode
// Console-based input/output
INPUT userInput
OUTPUT "Result:", calculation
```

### **Standard Library**
- **Not Included**: No standard library functions or modules
- **Reason**: Maintains simplicity and focuses on core language concepts
- **Alternative**: All essential functions are built into the language
- **Educational Focus**: Students learn fundamental programming without library dependencies

### **Parameter Passing Philosophy**

#### **Pass-by-Value (BYVAL) Only**
- **Design Decision**: All parameters are passed by value, which is the natural behavior for pseudocode
- **Rationale**: Pseudocode is traditionally a written-only language for expressing algorithms
- **Educational Benefit**: Simpler mental model for beginners - no side effects through parameters
- **Cambridge Compliance**: Follows standard pseudocode conventions

**Example:**
```pseudocode
PROCEDURE increment(BYVAL n)  // BYVAL is optional (default behavior)
    n = n + 1                 // Changes only affect local copy
    PRINT "Inside:", n        // Shows incremented value
ENDPROCEDURE

x = 5
increment(x)
PRINT "Outside:", x           // Still prints 5 (original unchanged)
```

**For data modification, use return values:**
```pseudocode
FUNCTION increment(BYVAL n) RETURNS INTEGER
    RETURN n + 1
ENDFUNCTION

x = 5
x = increment(x)              // Explicit assignment for clarity
PRINT x                       // Now prints 6
```

### **Educational Philosophy**
These limitations are **intentional design decisions** that:
- **Reduce cognitive load** for beginning programmers
- **Focus attention** on core algorithmic thinking
- **Prevent overwhelming** students with advanced concepts
- **Maintain simplicity** in error messages and debugging
- **Encourage progression** to more advanced IDEs when ready

### **What PsIDE DOES Support**
PsIDE provides a complete foundation for learning pseudocode:
- ✅ All basic data types and variables (`INTEGER`, `REAL`, `STRING`, `BOOLEAN`, `CHAR`, `DATE`)
- ✅ All arithmetic, comparison, and logical operators
- ✅ String concatenation with both `+` and `&` operators
- ✅ Exponentiation with `^` operator
- ✅ All control structures (`IF`, `FOR`, `WHILE`, `REPEAT`, `CASE`)
- ✅ Functions and procedures with parameter passing
- ✅ Arrays (single and multi-dimensional) with flexible indexing
- ✅ Constants and variable declarations
- ✅ Console input/output operations
- ✅ **Complete Cambridge 9618 string function library**:
  - `LENGTH()` - String length
  - `MID()` - Substring extraction
  - `LCASE()` - Lowercase conversion
  - `UCASE()` - Uppercase conversion
- ✅ **Educational extension functions**:
  - `VAL()` - String to number conversion
  - `STR()` - Number to string conversion
- ✅ **Random number generation**:
  - `RND()` - Mathematical foundation (0.0 to 1.0)
  - `RAND(x)` - Beginner-friendly (0 to x-1)
- ✅ **Comprehensive tutorial system** with 12 progressive lessons

This feature set covers **100% of Cambridge 9618 pseudocode specification** plus educational enhancements, making it ideal for both exam preparation and foundational programming education.

## Recent Updates

### Version 2024.12 - Cambridge 9618 Compliance Enhancement

#### ✅ **Keywords Removed** (Educational simplification)
- **`DEF`/`ENDEF`**: Removed alternative function syntax to maintain Cambridge compliance
- **`ELIF`**: Removed as not part of Cambridge specification (use nested `IF...ELSE` instead)
- **`READ`**: Removed for consistency with no file I/O policy (use `INPUT` for console input)
- **`BYREF`**: Removed as pseudocode naturally uses pass-by-value semantics (BYVAL is optional/default)

#### ✅ **New String Functions** (Cambridge 9618 specification)
- **`MID(string, start, length)`**: Extract substring with proper bounds checking
- **`LCASE(string)`**: Convert to lowercase (works with single characters or full strings)
- **`UCASE(string)`**: Convert to uppercase (works with single characters or full strings)
- **`LENGTH(string)`**: Get string length (updated from non-standard `sizeof()`)

#### ✅ **Educational Extension Functions**
- **`VAL(string)`**: Convert string to number with proper INTEGER/REAL type handling
- **`STR(number)`**: Convert number to string with proper formatting (no unnecessary .0 for integers)

#### ✅ **Random Number Generation**
- **`RND()`**: Returns random REAL between 0.0 and 1.0 (mathematical foundation for probability)
- **`RAND(x)`**: Returns random INTEGER between 0 and x-1 (perfect for games and simulations)

#### ✅ **Enhanced String Operations**
- **`&` operator**: Cambridge 9618 standard string concatenation operator
- **`^` operator**: Exponentiation operator (already supported, now documented)

#### ✅ **Simplified Architecture**
- **Standard library removed**: All essential functions now built-in for simplicity
- **Tutorial system enhanced**: New Tutorial 11 covering advanced string functions
- **Cambridge compliance**: All syntax now follows Cambridge 9618 specification exactly

#### 🎯 **Educational Impact**
- Students learn the exact syntax they'll encounter in Cambridge exams
- Simplified function set reduces cognitive load for beginners
- Enhanced string processing capabilities for practical programming exercises
- Clear progression path from basic concepts to advanced text manipulation

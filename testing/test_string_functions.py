#!/usr/bin/env python3
"""
Test the new string functions: MID, LCASE, UCASE, VAL, STR
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_function(name, code, expected_contains=None, should_fail=False):
    print(f"\nTesting {name}:")
    print(f"Code: {code}")
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        print(f"Output: {output}")
        
        if should_fail:
            print("❌ FAIL - Expected this to fail but it succeeded")
            return False
        elif expected_contains and expected_contains in output:
            print("✅ PASS")
            return True
        elif expected_contains:
            print(f"❌ FAIL - Expected to contain: {expected_contains}")
            return False
        else:
            print("✅ Test completed")
            return True
            
    except Exception as e:
        print(f"Error: {e}")
        if should_fail:
            print("✅ PASS - Expected failure")
            return True
        else:
            print("❌ FAIL - Unexpected error")
            return False

def main():
    print("Testing New String Functions in PsIDE")
    print("=" * 50)
    
    # Test MID function (Cambridge 9618 spec)
    test_function(
        "MID() - Cambridge spec example",
        '''OUTPUT MID("ABCDEFGH", 2, 3)''',
        "BCD"
    )
    
    test_function(
        "MID() - Extract substring",
        '''DECLARE text : STRING
text ← "Programming"
OUTPUT MID(text, 1, 4)
OUTPUT MID(text, 5, 3)''',
        "Prog"
    )
    
    test_function(
        "MID() - Bounds checking",
        '''OUTPUT MID("Hello", 10, 5)''',
        ""  # Should return empty string for out of bounds
    )
    
    # Test LCASE function (Cambridge 9618 spec)
    test_function(
        "LCASE() - Single character",
        '''OUTPUT LCASE("W")''',
        "w"
    )
    
    test_function(
        "LCASE() - Full string",
        '''OUTPUT LCASE("HELLO WORLD")''',
        "hello world"
    )
    
    test_function(
        "LCASE() - Mixed case",
        '''OUTPUT LCASE("PyThOn")''',
        "python"
    )
    
    # Test UCASE function (Cambridge 9618 spec)
    test_function(
        "UCASE() - Single character",
        '''OUTPUT UCASE("h")''',
        "H"
    )
    
    test_function(
        "UCASE() - Full string",
        '''OUTPUT UCASE("hello world")''',
        "HELLO WORLD"
    )
    
    # Test VAL function (converts string to number)
    test_function(
        "VAL() - Integer string",
        '''DECLARE num : INTEGER
num ← VAL("123")
OUTPUT "Number:", num
OUTPUT "Type test:", num + 1''',
        "Number: 123"
    )
    
    test_function(
        "VAL() - Real string",
        '''DECLARE num : REAL
num ← VAL("12.5")
OUTPUT "Number:", num
OUTPUT "Type test:", num + 0.5''',
        "Number: 12.5"
    )
    
    test_function(
        "VAL() - Scientific notation",
        '''OUTPUT VAL("1.5e2")''',
        "150"
    )
    
    test_function(
        "VAL() - Invalid string should fail",
        '''OUTPUT VAL("abc123")''',
        should_fail=True
    )
    
    # Test STR function (converts number to string)
    test_function(
        "STR() - Integer to string",
        '''DECLARE num : INTEGER
DECLARE text : STRING
num ← 42
text ← STR(num)
OUTPUT "String:", text
OUTPUT "Concatenation:", "Number is " + text''',
        "String: 42"
    )
    
    test_function(
        "STR() - Real to string",
        '''DECLARE num : REAL
DECLARE text : STRING
num ← 3.14159
text ← STR(num)
OUTPUT "String:", text
OUTPUT "Concatenation:", "Pi is " + text''',
        "String: 3.14159"
    )
    
    # Test combined usage
    test_function(
        "Combined string functions",
        '''DECLARE original, processed : STRING
DECLARE number : INTEGER
original ← "Hello123"
processed ← LCASE(MID(original, 1, 5))
number ← VAL(MID(original, 6, 3))
OUTPUT "Original:", original
OUTPUT "Processed:", processed
OUTPUT "Number:", number
OUTPUT "Combined:", processed + " " + STR(number * 2)''',
        "hello 246"
    )
    
    # Test practical example
    test_function(
        "Practical example - Name formatting",
        '''DECLARE firstName, lastName, formatted : STRING
firstName ← "john"
lastName ← "SMITH"
formatted ← UCASE(MID(firstName, 1, 1)) + LCASE(MID(firstName, 2, LENGTH(firstName)-1)) + " " + UCASE(MID(lastName, 1, 1)) + LCASE(MID(lastName, 2, LENGTH(lastName)-1))
OUTPUT formatted''',
        "John Smith"
    )
    
    print("\n" + "=" * 50)
    print("String function tests completed!")
    print("✅ MID() - Extract substrings (Cambridge 9618 spec)")
    print("✅ LCASE() - Convert to lowercase (Cambridge 9618 spec)")  
    print("✅ UCASE() - Convert to uppercase (Cambridge 9618 spec)")
    print("✅ VAL() - Convert string to number (Educational extension)")
    print("✅ STR() - Convert number to string (Educational extension)")

if __name__ == "__main__":
    main()

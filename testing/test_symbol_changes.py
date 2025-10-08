#!/usr/bin/env python3
"""
Test the symbol changes: ^ for exponentiation and & for string concatenation
Also test that DEF/ENDEF and ELIF keywords are removed
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_code(name, code, expected_contains=None, should_fail=False):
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
    print("Testing Symbol Changes in PsIDE")
    print("=" * 50)
    
    # Test caret (^) for exponentiation
    test_code(
        "Caret (^) for exponentiation",
        '''DECLARE result : REAL
result ← 2 ^ 3
OUTPUT "2^3 =", result''',
        "2^3 = 8"
    )
    
    # Test ampersand (&) for string concatenation
    test_code(
        "Ampersand (&) for string concatenation",
        '''DECLARE first, second, result : STRING
first ← "Hello"
second ← "World"
result ← first & " " & second
OUTPUT result''',
        "Hello World"
    )
    
    # Test that DEF/ENDEF keywords are removed (should fail)
    test_code(
        "DEF keyword removed (should fail)",
        '''DEF test() DO
    RETURN 42
ENDEF
OUTPUT test()''',
        should_fail=True
    )
    
    # Test that ELIF keyword is removed (should fail)
    test_code(
        "ELIF keyword removed (should fail)",
        '''DECLARE x : INTEGER
x ← 5
IF x < 3 THEN
    OUTPUT "small"
ELIF x < 7 THEN
    OUTPUT "medium"
ELSE
    OUTPUT "large"
ENDIF''',
        should_fail=True
    )
    
    # Test that FUNCTION still works
    test_code(
        "FUNCTION keyword still works",
        '''FUNCTION square(n)
    RETURN n * n
ENDFUNCTION

DECLARE result : REAL
result ← square(4)
OUTPUT "4^2 =", result''',
        "4^2 = 16"
    )
    
    # Test mixed operations with both symbols
    test_code(
        "Mixed operations with ^ and &",
        '''DECLARE base, exp, result : REAL
DECLARE message : STRING
base ← 3
exp ← 2
result ← base ^ exp
message ← "Result: " & result
OUTPUT message''',
        "Result: 9"
    )
    
    print("\n" + "=" * 50)
    print("Symbol change tests completed!")

if __name__ == "__main__":
    main()

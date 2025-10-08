#!/usr/bin/env python3
"""
Test the built-in functions we added
"""

from pseudocode_interpreter.core import Lexer, Parser, Interpreter

def test_builtin_function(name, code, expected_output=None):
    print(f"Testing {name}:")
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
        
        if expected_output and output == expected_output:
            print("✅ PASS")
        elif expected_output:
            print(f"❌ FAIL - Expected: {expected_output}")
        else:
            print("✅ Test completed")
        
        return True
    except Exception as e:
        print(f"❌ ERROR: {e}")
        return False

def main():
    print("Testing Built-in Functions")
    print("=" * 50)
    
    # Test sizeof with string
    test_builtin_function(
        "sizeof with string",
        'text ← "Hello"\nOUTPUT sizeof(text)',
        "5"
    )
    
    # Test sizeof with array
    test_builtin_function(
        "sizeof with array", 
        '''DECLARE arr : ARRAY[1:3] OF INTEGER
arr[1] ← 10
arr[2] ← 20
arr[3] ← 30
OUTPUT sizeof(arr)''',
        "3"
    )
    
    # Test toNum
    test_builtin_function(
        "toNum function",
        'OUTPUT toNum("123")',
        "123"
    )
    
    # Test string indexing
    test_builtin_function(
        "string indexing",
        'text ← "Hello"\nOUTPUT text[1]',
        "H"
    )
    
    print("\n" + "=" * 50)
    print("Built-in function tests completed!")

if __name__ == "__main__":
    main()

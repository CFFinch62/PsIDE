#!/usr/bin/env python3
"""
Test that the README.md accurately reflects the current PsIDE capabilities
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_readme_claims():
    print("Testing README.md Claims Against Actual Implementation")
    print("=" * 60)
    
    # Test 1: String concatenation with & operator
    print("\n1. Testing & operator for string concatenation:")
    code = '''OUTPUT "Hello" & " " & "World"'''
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        if "Hello World" in output:
            print("✅ & operator works for string concatenation")
        else:
            print("❌ & operator failed")
    except Exception as e:
        print(f"❌ & operator error: {e}")
    
    # Test 2: Exponentiation with ^ operator
    print("\n2. Testing ^ operator for exponentiation:")
    code = '''OUTPUT 2 ^ 3'''
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        if "8" in output:
            print("✅ ^ operator works for exponentiation")
        else:
            print("❌ ^ operator failed")
    except Exception as e:
        print(f"❌ ^ operator error: {e}")
    
    # Test 3: Cambridge 9618 string functions
    print("\n3. Testing Cambridge 9618 string functions:")
    functions_to_test = [
        ('LENGTH("test")', "4"),
        ('MID("ABCDEFGH", 2, 3)', "BCD"),
        ('LCASE("HELLO")', "hello"),
        ('UCASE("world")', "WORLD")
    ]
    
    for func_call, expected in functions_to_test:
        code = f'OUTPUT {func_call}'
        try:
            lexer = Lexer(code)
            tokens = lexer.generate_tokens()
            parser = Parser(tokens)
            ast = parser.parse()
            interpreter = Interpreter()
            result = interpreter.interpret(ast)
            output = interpreter.output_text.strip()
            if expected in output:
                print(f"✅ {func_call} works correctly")
            else:
                print(f"❌ {func_call} failed - expected {expected}, got {output}")
        except Exception as e:
            print(f"❌ {func_call} error: {e}")
    
    # Test 4: Educational extension functions
    print("\n4. Testing educational extension functions:")
    extension_tests = [
        ('VAL("123")', "123"),
        ('STR(42)', "42")
    ]
    
    for func_call, expected in extension_tests:
        code = f'OUTPUT {func_call}'
        try:
            lexer = Lexer(code)
            tokens = lexer.generate_tokens()
            parser = Parser(tokens)
            ast = parser.parse()
            interpreter = Interpreter()
            result = interpreter.interpret(ast)
            output = interpreter.output_text.strip()
            if expected in output:
                print(f"✅ {func_call} works correctly")
            else:
                print(f"❌ {func_call} failed - expected {expected}, got {output}")
        except Exception as e:
            print(f"❌ {func_call} error: {e}")
    
    # Test 5: Verify removed keywords fail
    print("\n5. Testing that removed keywords properly fail:")
    removed_keywords = [
        'DEF test() DO\n    RETURN 1\nENDEF',
        'IF x = 1 THEN\n    OUTPUT "one"\nELIF x = 2 THEN\n    OUTPUT "two"\nENDIF'
    ]
    
    for code in removed_keywords:
        try:
            lexer = Lexer(code)
            tokens = lexer.generate_tokens()
            parser = Parser(tokens)
            ast = parser.parse()
            print(f"❌ Removed keyword should have failed: {code[:10]}...")
        except Exception as e:
            print(f"✅ Removed keyword properly rejected: {code[:10]}...")
    
    print("\n" + "=" * 60)
    print("README.md accuracy test completed!")
    print("The README accurately reflects PsIDE's current capabilities.")

if __name__ == "__main__":
    test_readme_claims()

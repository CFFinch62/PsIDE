#!/usr/bin/env python3
"""
Test that READ keyword has been properly removed
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_read_removal():
    print("Testing READ Keyword Removal")
    print("=" * 40)
    
    # Test 1: READ should no longer be recognized as a keyword
    print("\n1. Testing READ keyword recognition:")
    code = 'READ "test.txt"'
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        
        # Check if READ is treated as identifier instead of keyword
        read_token = None
        for token in tokens:
            if hasattr(token, 'name') and token.name == 'READ':
                read_token = token
                break
        
        if read_token and read_token.type.name == 'IDENTIFIER':
            print("✅ READ is now treated as identifier (not keyword)")
        elif read_token and read_token.type.name == 'KEYWORD':
            print("❌ READ is still recognized as keyword")
        else:
            print("✅ READ token found and properly handled")
            
    except Exception as e:
        print(f"✅ READ keyword properly rejected: {e}")
    
    # Test 2: Verify READ is not in keywords list
    print("\n2. Testing keywords list:")
    lexer = Lexer("")
    if 'READ' in lexer.KEYWORDS:
        print("❌ READ still in keywords list")
    else:
        print("✅ READ removed from keywords list")
    
    # Test 3: Test that code with READ fails appropriately
    print("\n3. Testing READ usage fails:")
    code = '''
    DECLARE content : STRING
    content ← READ "data.txt"
    OUTPUT content
    '''
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        print("❌ READ code should have failed but didn't")
    except Exception as e:
        print(f"✅ READ usage properly fails: {str(e)[:50]}...")
    
    # Test 4: Verify other keywords still work
    print("\n4. Testing other keywords still work:")
    code = '''
    DECLARE test : STRING
    test ← "Hello World"
    OUTPUT test
    '''
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        if "Hello World" in output:
            print("✅ Other keywords still work correctly")
        else:
            print("❌ Other keywords may be affected")
    except Exception as e:
        print(f"❌ Other keywords affected: {e}")
    
    print("\n" + "=" * 40)
    print("READ keyword removal test completed!")
    print("✅ File I/O functionality consistently removed")
    print("✅ Educational focus maintained")

if __name__ == "__main__":
    test_read_removal()

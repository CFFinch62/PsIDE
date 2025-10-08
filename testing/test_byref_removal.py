#!/usr/bin/env python3
"""
Test that BYREF keyword has been properly removed and BYVAL works correctly
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_byref_removal():
    print("Testing BYREF Removal and BYVAL Functionality")
    print("=" * 50)
    
    # Test 1: BYREF should no longer be recognized as a keyword
    print("\n1. Testing BYREF keyword recognition:")
    code = 'PROCEDURE test(BYREF x)\n    x = x + 1\nENDPROCEDURE'
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        print("❌ BYREF should have failed but didn't")
    except Exception as e:
        print(f"✅ BYREF properly rejected: {str(e)[:50]}...")
    
    # Test 2: Verify BYREF is not in keywords list
    print("\n2. Testing keywords list:")
    lexer = Lexer("")
    if 'BYREF' in lexer.KEYWORDS:
        print("❌ BYREF still in keywords list")
    else:
        print("✅ BYREF removed from keywords list")
    
    # Test 3: BYVAL should still work (optional)
    print("\n3. Testing BYVAL functionality:")
    code = '''
    PROCEDURE test(BYVAL x)
        x ← x + 10
        OUTPUT "Inside procedure:", x
    ENDPROCEDURE
    
    DECLARE num : INTEGER
    num ← 5
    OUTPUT "Before procedure:", num
    CALL test(num)
    OUTPUT "After procedure:", num
    '''
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        
        if "Before procedure: 5" in output and "After procedure: 5" in output and "Inside procedure: 15" in output:
            print("✅ BYVAL works correctly (pass-by-value semantics)")
        else:
            print("❌ BYVAL not working correctly")
            print(f"Output: {output}")
    except Exception as e:
        print(f"❌ BYVAL failed: {e}")
    
    # Test 4: Parameters without BYVAL should work (default behavior)
    print("\n4. Testing default parameter behavior (no BYVAL keyword):")
    code = '''
    PROCEDURE test(x)
        x ← x + 20
        OUTPUT "Inside procedure:", x
    ENDPROCEDURE
    
    DECLARE num : INTEGER
    num ← 10
    OUTPUT "Before procedure:", num
    CALL test(num)
    OUTPUT "After procedure:", num
    '''
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        
        if "Before procedure: 10" in output and "After procedure: 10" in output and "Inside procedure: 30" in output:
            print("✅ Default parameter behavior works (pass-by-value)")
        else:
            print("❌ Default parameter behavior not working")
            print(f"Output: {output}")
    except Exception as e:
        print(f"❌ Default parameters failed: {e}")
    
    # Test 5: Function with return value (proper way to modify data)
    print("\n5. Testing function return values (proper data modification):")
    code = '''
    FUNCTION increment(x) RETURNS INTEGER
        RETURN x + 1
    ENDFUNCTION
    
    DECLARE num : INTEGER
    num ← 5
    OUTPUT "Original:", num
    num ← increment(num)
    OUTPUT "After increment:", num
    '''
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        
        if "Original: 5" in output and "After increment: 6" in output:
            print("✅ Function return values work correctly")
        else:
            print("❌ Function return values not working")
            print(f"Output: {output}")
    except Exception as e:
        print(f"❌ Function return failed: {e}")
    
    print("\n" + "=" * 50)
    print("BYREF removal test completed!")
    print("✅ Simplified parameter passing model")
    print("✅ Natural pseudocode semantics (pass-by-value)")
    print("✅ Clear educational approach")

if __name__ == "__main__":
    test_byref_removal()

#!/usr/bin/env python3
"""
Test that the updated tutorial works with LENGTH() function
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_tutorial_snippet():
    # Test a snippet from the updated tutorial
    code = '''
    // Test LENGTH function from tutorial
    DECLARE text : STRING
    DECLARE i : INTEGER
    
    text ← "Hello"
    
    OUTPUT "String:", text
    OUTPUT "Length:", LENGTH(text)
    
    // Display each character using LENGTH
    FOR i ← 1 TO LENGTH(text)
        OUTPUT "Position " + i + ": " + text[i]
    NEXT i
    '''
    
    print("Testing tutorial snippet with LENGTH():")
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
        
        # Check if expected outputs are present
        expected_parts = [
            "String: Hello",
            "Length: 5",
            "Position 1: H",
            "Position 5: o"
        ]
        
        success = True
        for part in expected_parts:
            if part not in output:
                print(f"❌ Missing expected output: {part}")
                success = False
        
        if success:
            print("\n✅ Tutorial snippet with LENGTH() works correctly!")
        else:
            print("\n❌ Tutorial snippet failed")
            
        return success
        
    except Exception as e:
        print(f"❌ ERROR: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    test_tutorial_snippet()

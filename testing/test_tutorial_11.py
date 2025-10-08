#!/usr/bin/env python3
"""
Test the new tutorial 11 - Advanced String Functions
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_tutorial():
    print("Testing Tutorial 11 - Advanced String Functions")
    print("=" * 50)
    
    # Read the tutorial file
    try:
        with open('projects/BeginnerTutorial/11_advanced_string_functions.psc', 'r') as f:
            code = f.read()
    except FileNotFoundError:
        print("❌ Tutorial file not found")
        return False
    
    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        output = interpreter.output_text.strip()
        
        print("Tutorial executed successfully!")
        print("\nFirst few lines of output:")
        lines = output.split('\n')
        for i, line in enumerate(lines[:10]):
            print(f"{i+1:2d}: {line}")
        
        if len(lines) > 10:
            print(f"... and {len(lines) - 10} more lines")
        
        # Check for key expected outputs
        expected_parts = [
            "MID(\"Programming\", 1, 4) = Prog",
            "John Smith",
            "VAL(\"123\") = 123",
            "STR(42) = \"42\"",
            "Cambridge 9618 Functions"
        ]
        
        success = True
        for part in expected_parts:
            if part not in output:
                print(f"❌ Missing expected output: {part}")
                success = False
        
        if success:
            print("\n✅ Tutorial 11 works perfectly!")
            print("✅ All string functions demonstrated successfully")
        else:
            print("\n❌ Some expected outputs missing")
            
        return success
        
    except Exception as e:
        print(f"❌ ERROR: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    test_tutorial()

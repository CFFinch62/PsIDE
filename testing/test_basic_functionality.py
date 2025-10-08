#!/usr/bin/env python3
"""
Test basic functionality still works after our changes
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_basic_code():
    code = '''
    // Basic PsIDE functionality test
    DECLARE name : STRING
    DECLARE age : INTEGER
    DECLARE message : STRING
    
    name ← "Alice"
    age ← 25
    
    // Test string concatenation with +
    message ← "Hello " + name + ", you are " + age + " years old."
    OUTPUT message
    
    // Test string concatenation with &
    message ← "Using & operator: " & name & " is " & age
    OUTPUT message
    
    // Test exponentiation
    DECLARE power : REAL
    power ← 2 ^ 4
    OUTPUT "2^4 =", power
    
    // Test IF-ELSE (without ELIF)
    IF age >= 18 THEN
        OUTPUT name + " is an adult"
    ELSE
        OUTPUT name + " is a minor"
    ENDIF
    
    // Test FUNCTION (not DEF)
    FUNCTION greet(person)
        RETURN "Greetings, " & person & "!"
    ENDFUNCTION
    
    OUTPUT greet(name)
    '''
    
    print("Testing basic functionality:")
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
        print("\n✅ Basic functionality test PASSED")
        return True
        
    except Exception as e:
        print(f"❌ ERROR: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    test_basic_code()

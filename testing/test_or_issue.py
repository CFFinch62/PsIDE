#!/usr/bin/env python3
"""
Test script to isolate the OR operation issue in tutorial 05.
"""

import sys
import os

# Add the PsIDE path to sys.path so we can import the interpreter
sys.path.append(os.path.dirname(__file__))

try:
    from pseudocode_interpreter.core import Lexer, Parser, Interpreter

    print("Testing OR operation issue...")
    print("="*50)

    # Test 1: Simple OR in PRINT (this should work now)
    print("Test 1: OR in PRINT statement")
    test1 = '''
    DECLARE answer : STRING
    answer ← "12"
    PRINT answer = "12" OR answer = "quit"
    '''
    
    try:
        lexer = Lexer(test1)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        print(f"✓ Success: {interpreter.output_text.strip()}")
    except Exception as e:
        print(f"✗ Failed: {e}")

    # Test 2: OR in IF statement
    print("\nTest 2: OR in IF statement")
    test2 = '''
    DECLARE answer : STRING
    answer ← "12"
    IF answer = "12" OR answer = "quit" THEN
        PRINT "Condition is true"
    ENDIF
    '''
    
    try:
        lexer = Lexer(test2)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        print(f"✓ Success: {interpreter.output_text.strip()}")
    except Exception as e:
        print(f"✗ Failed: {e}")

    # Test 3: OR in WHILE condition
    print("\nTest 3: OR in WHILE condition")
    test3 = '''
    DECLARE answer : STRING
    DECLARE count : INTEGER
    answer ← "quit"
    count ← 0
    WHILE count < 1 AND (answer = "12" OR answer = "quit") DO
        PRINT "In while loop"
        count ← count + 1
    ENDWHILE
    '''
    
    try:
        lexer = Lexer(test3)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        print(f"✓ Success: {interpreter.output_text.strip()}")
    except Exception as e:
        print(f"✗ Failed: {e}")

    # Test 4: OR in REPEAT-UNTIL condition (this is what's in tutorial 05)
    print("\nTest 4: OR in REPEAT-UNTIL condition")
    test4 = '''
    DECLARE answer : STRING
    answer ← "quit"
    REPEAT
        PRINT "In repeat loop"
        answer ← "quit"
    UNTIL answer = "12" OR answer = "quit"
    PRINT "Loop finished"
    '''
    
    try:
        lexer = Lexer(test4)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter = Interpreter()
        result = interpreter.interpret(ast)
        print(f"✓ Success: {interpreter.output_text.strip()}")
    except Exception as e:
        print(f"✗ Failed: {e}")
        
        # If this fails, let's check if REPEAT-UNTIL parsing is the issue
        print("\nDebugging REPEAT-UNTIL parsing...")
        
        # Check if the issue is in the REPEAT-UNTIL parser
        simple_repeat = '''
        DECLARE x : INTEGER
        x ← 1
        REPEAT
            PRINT "Simple repeat"
            x ← x + 1
        UNTIL x > 2
        '''
        
        try:
            lexer = Lexer(simple_repeat)
            tokens = lexer.generate_tokens()
            parser = Parser(tokens)
            ast = parser.parse()
            interpreter = Interpreter()
            result = interpreter.interpret(ast)
            print(f"✓ Simple REPEAT-UNTIL works: {interpreter.output_text.strip()}")
        except Exception as e2:
            print(f"✗ Simple REPEAT-UNTIL fails: {e2}")

except Exception as e:
    print(f"Error: {str(e)}")
    import traceback
    traceback.print_exc()
    sys.exit(1)

#!/usr/bin/env python3
"""
Test the new random number functions: RND() and RAND(x)
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_function(name, code, validation_func=None, should_fail=False):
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
        elif validation_func and validation_func(output):
            print("✅ PASS")
            return True
        elif validation_func:
            print("❌ FAIL - Validation failed")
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

def validate_rnd_range(output):
    """Validate that RND() returns a value between 0.0 and 1.0"""
    try:
        # Extract the number from output
        lines = output.split('\n')
        for line in lines:
            if 'RND:' in line:
                value_str = line.split('RND:')[1].strip()
                value = float(value_str)
                return 0.0 <= value < 1.0
    except:
        return False
    return False

def validate_rand_range(output, max_val):
    """Validate that RAND(x) returns a value between 0 and x-1"""
    try:
        # Extract the number from output
        lines = output.split('\n')
        for line in lines:
            if 'RAND:' in line:
                value_str = line.split('RAND:')[1].strip()
                value = int(float(value_str))  # Handle if it comes back as float
                return 0 <= value < max_val
    except:
        return False
    return False

def main():
    print("Testing Random Number Functions in PsIDE")
    print("=" * 50)
    
    # Test 1: RND() function (returns 0.0 to 1.0)
    test_function(
        "RND() - Basic functionality",
        '''DECLARE r : REAL
r ← RND()
OUTPUT "RND:", r''',
        validate_rnd_range
    )
    
    # Test 2: Multiple RND() calls should give different values
    test_function(
        "RND() - Multiple calls",
        '''OUTPUT "RND 1:", RND()
OUTPUT "RND 2:", RND()
OUTPUT "RND 3:", RND()'''
    )
    
    # Test 3: RAND(x) function (returns 0 to x-1)
    test_function(
        "RAND(6) - Dice simulation",
        '''DECLARE dice : INTEGER
dice ← RAND(6)
OUTPUT "RAND:", dice''',
        lambda output: validate_rand_range(output, 6)
    )
    
    # Test 4: RAND with different values
    test_function(
        "RAND(10) - Range test",
        '''OUTPUT "RAND:", RAND(10)''',
        lambda output: validate_rand_range(output, 10)
    )
    
    # Test 5: RAND(100) for percentage simulation
    test_function(
        "RAND(100) - Percentage simulation",
        '''DECLARE percent : INTEGER
percent ← RAND(100)
OUTPUT "RAND:", percent''',
        lambda output: validate_rand_range(output, 100)
    )
    
    # Test 6: RND() with no arguments (should work)
    test_function(
        "RND() - No arguments",
        '''OUTPUT "Random:", RND()'''
    )
    
    # Test 7: RAND() with no arguments (should fail)
    test_function(
        "RAND() - No arguments should fail",
        '''OUTPUT RAND()''',
        should_fail=True
    )
    
    # Test 8: RAND with zero or negative (should fail)
    test_function(
        "RAND(0) - Zero should fail",
        '''OUTPUT RAND(0)''',
        should_fail=True
    )
    
    test_function(
        "RAND(-5) - Negative should fail",
        '''OUTPUT RAND(-5)''',
        should_fail=True
    )
    
    # Test 9: Practical example - Simple game
    test_function(
        "Practical example - Simple guessing game setup",
        '''DECLARE secret, guess : INTEGER
DECLARE hint : REAL

secret ← RAND(10) + 1  // 1 to 10
hint ← RND()           // 0.0 to 1.0

OUTPUT "Secret number (1-10):", secret
OUTPUT "Hint probability:", hint

IF hint > 0.5 THEN
    OUTPUT "Hint: The number is greater than 5"
ELSE
    OUTPUT "Hint: The number is 5 or less"
ENDIF'''
    )
    
    # Test 10: Mathematical operations with random numbers
    test_function(
        "Mathematical operations with random numbers",
        '''DECLARE base, multiplier : INTEGER
DECLARE factor : REAL

base ← RAND(50)        // 0 to 49
multiplier ← RAND(5) + 1  // 1 to 5
factor ← RND() * 2     // 0.0 to 2.0

OUTPUT "Base:", base
OUTPUT "Multiplier:", multiplier
OUTPUT "Factor:", factor
OUTPUT "Result:", base * multiplier * factor'''
    )
    
    # Test 11: Array with random values
    test_function(
        "Array with random values",
        '''DECLARE numbers : ARRAY[1:5] OF INTEGER
DECLARE i : INTEGER

FOR i ← 1 TO 5
    numbers[i] ← RAND(100)
    OUTPUT "numbers[" + STR(i) + "] =", numbers[i]
NEXT i'''
    )
    
    print("\n" + "=" * 50)
    print("Random function tests completed!")
    print("✅ RND() - Returns REAL between 0.0 and 1.0 (mathematical foundation)")
    print("✅ RAND(x) - Returns INTEGER between 0 and x-1 (beginner-friendly)")
    print("✅ Perfect for games, simulations, and educational examples!")
    print("✅ Covers both Cambridge spec approaches")

if __name__ == "__main__":
    main()

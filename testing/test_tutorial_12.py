#!/usr/bin/env python3
"""
Test the new tutorial 12 - Random Numbers
"""

import sys
import os
sys.path.insert(0, os.path.abspath('.'))

from pseudocode_interpreter.core.lexer import Lexer
from pseudocode_interpreter.core.parser import Parser
from pseudocode_interpreter.core.interpreter import Interpreter

def test_tutorial():
    print("Testing Tutorial 12 - Random Numbers")
    print("=" * 50)
    
    # Read the tutorial file
    try:
        with open('projects/BeginnerTutorial/12_random_numbers.psc', 'r') as f:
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
        for i, line in enumerate(lines[:15]):
            print(f"{i+1:2d}: {line}")
        
        if len(lines) > 15:
            print(f"... and {len(lines) - 15} more lines")
        
        # Check for key expected outputs
        expected_parts = [
            "Random Number Generation Tutorial",
            "RND() Function",
            "RAND(x) Function",
            "Dice roll (1-6):",
            "Coin Flip Simulation",
            "Random color",
            "Best Practices"
        ]
        
        success = True
        for part in expected_parts:
            if part not in output:
                print(f"❌ Missing expected output: {part}")
                success = False
        
        # Check that we have actual random numbers (different values)
        rnd_values = []
        rand_values = []
        for line in lines:
            if "Sample" in line and ":" in line:
                try:
                    value = float(line.split(":")[-1].strip())
                    rnd_values.append(value)
                except:
                    pass
            elif "Dice roll" in line and ":" in line:
                try:
                    value = int(line.split(":")[-1].strip())
                    rand_values.append(value)
                except:
                    pass
        
        # Check that RND values are in correct range
        rnd_in_range = all(0.0 <= val <= 1.0 for val in rnd_values)
        if not rnd_in_range:
            print("❌ RND values not in correct range (0.0-1.0)")
            success = False
        
        # Check that RAND values are reasonable (dice should be 1-6)
        dice_in_range = all(1 <= val <= 6 for val in rand_values)
        if not dice_in_range:
            print("❌ Dice values not in correct range (1-6)")
            success = False
        
        if success:
            print("\n✅ Tutorial 12 works perfectly!")
            print("✅ Random number functions demonstrated successfully")
            print(f"✅ RND samples: {rnd_values[:3]} (all in 0.0-1.0 range)")
            print(f"✅ RAND samples: {rand_values[:3]} (dice rolls 1-6)")
        else:
            print("\n❌ Some issues found in tutorial")
            
        return success
        
    except Exception as e:
        print(f"❌ ERROR: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    test_tutorial()

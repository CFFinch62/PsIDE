PROGRAM SimpleCalculator
    // Simple calculator that performs basic arithmetic operations
    // Demonstrates: Input/Output, Variables, Control Structures
    
    DECLARE num1, num2 : REAL
    DECLARE operation : CHAR
    DECLARE result : REAL
    DECLARE continue : BOOLEAN
    
    continue ← TRUE
    
    WHILE continue
        // Get first number
        OUTPUT "Enter first number: "
        INPUT num1
        
        // Get operation
        OUTPUT "Enter operation (+, -, *, /): "
        INPUT operation
        
        // Get second number
        OUTPUT "Enter second number: "
        INPUT num2
        
        // Perform calculation based on operation
        CASE OF operation
            '+' : result ← num1 + num2
            '-' : result ← num1 - num2
            '*' : result ← num1 * num2
            '/' : IF num2 ≠ 0 THEN
                      result ← num1 / num2
                  ELSE
                      OUTPUT "Error: Division by zero!"
                      result ← 0
                  END IF
            OTHERWISE : OUTPUT "Invalid operation!"
                       result ← 0
        END CASE
        
        // Display result
        IF operation = '/' AND num2 = 0 THEN
            // Error already displayed above
        ELSE
            OUTPUT num1 + " " + operation + " " + num2 + " = " + result
        END IF
        
        // Ask if user wants to continue
        OUTPUT "Calculate another? (Y/N): "
        INPUT continue
        IF continue = 'Y' OR continue = 'y' THEN
            continue ← TRUE
        ELSE
            continue ← FALSE
        END IF
    END WHILE
    
    OUTPUT "Thank you for using Simple Calculator!"
END PROGRAM

/*
Expected Output:
Enter first number: 10
Enter operation (+, -, *, /): +
Enter second number: 5
10 + 5 = 15
Calculate another? (Y/N): N
Thank you for using Simple Calculator!

Complexity Analysis:
- Time Complexity: O(1) per calculation
- Space Complexity: O(1) - constant memory usage
- Input Validation: Basic division by zero check
*/ 
PROGRAM FunctionLibrary
    // Library of common mathematical functions
    // Demonstrates: Function definitions, Mathematical operations, Return values
    
    DECLARE choice : INTEGER
    DECLARE num1, num2 : REAL
    DECLARE result : REAL
    
    OUTPUT "=== Mathematical Function Library ==="
    OUTPUT "1. Basic arithmetic functions"
    OUTPUT "2. Power and root functions"
    OUTPUT "3. Trigonometric functions"
    OUTPUT "4. Statistical functions"
    OUTPUT "5. Number theory functions"
    OUTPUT "Enter your choice (1-5): "
    INPUT choice
    
    CASE OF choice
        1 : CALL BasicArithmetic()
        2 : CALL PowerAndRoot()
        3 : CALL Trigonometric()
        4 : CALL Statistical()
        5 : CALL NumberTheory()
        OTHERWISE : OUTPUT "Invalid choice! Using basic arithmetic."
                   CALL BasicArithmetic()
    END CASE
    
    OUTPUT "Function library demonstration complete!"
END PROGRAM

PROCEDURE BasicArithmetic()
    // Demonstrate basic arithmetic functions
    DECLARE a, b : REAL
    DECLARE result : REAL
    
    OUTPUT ""
    OUTPUT "=== Basic Arithmetic Functions ==="
    
    OUTPUT "Enter first number: "
    INPUT a
    OUTPUT "Enter second number: "
    INPUT b
    
    OUTPUT "Addition: " + a + " + " + b + " = " + ADD(a, b)
    OUTPUT "Subtraction: " + a + " - " + b + " = " + SUBTRACT(a, b)
    OUTPUT "Multiplication: " + a + " × " + b + " = " + MULTIPLY(a, b)
    
    IF b ≠ 0 THEN
        OUTPUT "Division: " + a + " ÷ " + b + " = " + ROUND(DIVIDE(a, b), 4)
        OUTPUT "Modulo: " + a + " MOD " + b + " = " + MODULO(a, b)
    ELSE
        OUTPUT "Division: Cannot divide by zero"
        OUTPUT "Modulo: Cannot calculate modulo with zero"
    END IF
    
    OUTPUT "Absolute value of " + a + ": " + ABSOLUTE(a)
    OUTPUT "Absolute value of " + b + ": " + ABSOLUTE(b)
    OUTPUT "Maximum: " + MAXIMUM(a, b)
    OUTPUT "Minimum: " + MINIMUM(a, b)
END PROCEDURE

FUNCTION ADD(x : REAL, y : REAL) RETURNS REAL
    // Add two numbers
    RETURN x + y
END FUNCTION

FUNCTION SUBTRACT(x : REAL, y : REAL) RETURNS REAL
    // Subtract y from x
    RETURN x - y
END FUNCTION

FUNCTION MULTIPLY(x : REAL, y : REAL) RETURNS REAL
    // Multiply two numbers
    RETURN x * y
END FUNCTION

FUNCTION DIVIDE(x : REAL, y : REAL) RETURNS REAL
    // Divide x by y
    IF y = 0 THEN
        RETURN 0  // Return 0 for division by zero
    ELSE
        RETURN x / y
    END IF
END FUNCTION

FUNCTION MODULO(x : REAL, y : REAL) RETURNS REAL
    // Calculate x modulo y
    IF y = 0 THEN
        RETURN 0
    ELSE
        RETURN x - (y * INT(x / y))
    END IF
END FUNCTION

FUNCTION ABSOLUTE(x : REAL) RETURNS REAL
    // Return absolute value
    IF x < 0 THEN
        RETURN -x
    ELSE
        RETURN x
    END IF
END FUNCTION

FUNCTION MAXIMUM(x : REAL, y : REAL) RETURNS REAL
    // Return maximum of two numbers
    IF x > y THEN
        RETURN x
    ELSE
        RETURN y
    END IF
END FUNCTION

FUNCTION MINIMUM(x : REAL, y : REAL) RETURNS REAL
    // Return minimum of two numbers
    IF x < y THEN
        RETURN x
    ELSE
        RETURN y
    END IF
END FUNCTION

PROCEDURE PowerAndRoot()
    // Demonstrate power and root functions
    DECLARE base, exponent : REAL
    DECLARE number : REAL
    
    OUTPUT ""
    OUTPUT "=== Power and Root Functions ==="
    
    OUTPUT "Enter base number: "
    INPUT base
    OUTPUT "Enter exponent: "
    INPUT exponent
    OUTPUT "Enter number for root calculation: "
    INPUT number
    
    OUTPUT "Power: " + base + "^" + exponent + " = " + POWER(base, exponent)
    OUTPUT "Square root of " + number + ": " + ROUND(SQUARE_ROOT(number), 4)
    OUTPUT "Cube root of " + number + ": " + ROUND(CUBE_ROOT(number), 4)
    OUTPUT "Nth root of " + number + " (n=4): " + ROUND(NTH_ROOT(number, 4), 4)
    
    // Demonstrate factorial
    DECLARE n : INTEGER
    OUTPUT "Enter number for factorial: "
    INPUT n
    IF n >= 0 AND n <= 12 THEN
        OUTPUT "Factorial of " + n + ": " + FACTORIAL(n)
    ELSE
        OUTPUT "Factorial: Number must be 0-12 for integer calculation"
    END IF
END PROCEDURE

FUNCTION POWER(base : REAL, exponent : REAL) RETURNS REAL
    // Calculate base raised to exponent
    DECLARE result : REAL
    DECLARE i : INTEGER
    
    IF exponent = 0 THEN
        RETURN 1
    ELSE IF exponent > 0 THEN
        result ← 1
        FOR i ← 1 TO INT(exponent)
            result ← result * base
        NEXT i
        RETURN result
    ELSE
        RETURN 1 / POWER(base, -exponent)
    END IF
END FUNCTION

FUNCTION SQUARE_ROOT(x : REAL) RETURNS REAL
    // Calculate square root using Newton's method
    DECLARE guess : REAL
    
    IF x < 0 THEN
        RETURN 0  // Return 0 for negative numbers
    ELSE IF x = 0 THEN
        RETURN 0
    ELSE
        guess ← x / 2
        WHILE ABSOLUTE(guess * guess - x) > 0.0001
            guess ← (guess + x / guess) / 2
        END WHILE
        RETURN guess
    END IF
END FUNCTION

FUNCTION CUBE_ROOT(x : REAL) RETURNS REAL
    // Calculate cube root using Newton's method
    DECLARE guess : REAL
    
    IF x = 0 THEN
        RETURN 0
    ELSE
        guess ← x / 3
        WHILE ABSOLUTE(guess * guess * guess - x) > 0.0001
            guess ← (2 * guess + x / (guess * guess)) / 3
        END WHILE
        RETURN guess
    END IF
END FUNCTION

FUNCTION NTH_ROOT(x : REAL, n : INTEGER) RETURNS REAL
    // Calculate nth root using Newton's method
    DECLARE guess : REAL
    
    IF x = 0 THEN
        RETURN 0
    ELSE IF n = 0 THEN
        RETURN 0
    ELSE
        guess ← x / n
        WHILE ABSOLUTE(POWER(guess, n) - x) > 0.0001
            guess ← ((n - 1) * guess + x / POWER(guess, n - 1)) / n
        END WHILE
        RETURN guess
    END IF
END FUNCTION

FUNCTION FACTORIAL(n : INTEGER) RETURNS INTEGER
    // Calculate factorial
    DECLARE result : INTEGER
    DECLARE i : INTEGER
    
    IF n < 0 THEN
        RETURN 0
    ELSE IF n = 0 OR n = 1 THEN
        RETURN 1
    ELSE
        result ← 1
        FOR i ← 2 TO n
            result ← result * i
        NEXT i
        RETURN result
    END IF
END FUNCTION

PROCEDURE Trigonometric()
    // Demonstrate trigonometric functions
    DECLARE angle : REAL
    
    OUTPUT ""
    OUTPUT "=== Trigonometric Functions ==="
    OUTPUT "Enter angle in degrees: "
    INPUT angle
    
    DECLARE radians : REAL
    radians ← angle * 3.14159 / 180  // Convert to radians
    
    OUTPUT "Angle: " + angle + "° (" + ROUND(radians, 4) + " radians)"
    OUTPUT "Sine: " + ROUND(SINE(radians), 4)
    OUTPUT "Cosine: " + ROUND(COSINE(radians), 4)
    OUTPUT "Tangent: " + ROUND(TANGENT(radians), 4)
    
    // Inverse functions
    DECLARE value : REAL
    OUTPUT "Enter value for inverse functions (-1 to 1): "
    INPUT value
    
    IF value >= -1 AND value <= 1 THEN
        OUTPUT "Arcsin(" + value + "): " + ROUND(ARCSINE(value) * 180 / 3.14159, 2) + "°"
        OUTPUT "Arccos(" + value + "): " + ROUND(ARCCOSINE(value) * 180 / 3.14159, 2) + "°"
    ELSE
        OUTPUT "Value must be between -1 and 1 for inverse functions"
    END IF
END PROCEDURE

FUNCTION SINE(x : REAL) RETURNS REAL
    // Calculate sine using Taylor series approximation
    DECLARE result : REAL
    DECLARE term : REAL
    DECLARE i : INTEGER
    
    // Normalize to [-π, π]
    WHILE x > 3.14159
        x ← x - 2 * 3.14159
    END WHILE
    WHILE x < -3.14159
        x ← x + 2 * 3.14159
    END WHILE
    
    result ← 0
    term ← x
    
    FOR i ← 1 TO 10
        result ← result + term
        term ← -term * x * x / ((2 * i) * (2 * i + 1))
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION COSINE(x : REAL) RETURNS REAL
    // Calculate cosine using Taylor series approximation
    DECLARE result : REAL
    DECLARE term : REAL
    DECLARE i : INTEGER
    
    // Normalize to [-π, π]
    WHILE x > 3.14159
        x ← x - 2 * 3.14159
    END WHILE
    WHILE x < -3.14159
        x ← x + 2 * 3.14159
    END WHILE
    
    result ← 0
    term ← 1
    
    FOR i ← 1 TO 10
        result ← result + term
        term ← -term * x * x / ((2 * i - 1) * (2 * i))
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION TANGENT(x : REAL) RETURNS REAL
    // Calculate tangent
    DECLARE cos : REAL
    cos ← COSINE(x)
    
    IF cos = 0 THEN
        RETURN 0  // Return 0 for undefined tangent
    ELSE
        RETURN SINE(x) / cos
    END IF
END FUNCTION

FUNCTION ARCSINE(x : REAL) RETURNS REAL
    // Calculate arcsine using approximation
    DECLARE result : REAL
    
    IF x = 0 THEN
        RETURN 0
    ELSE IF x = 1 THEN
        RETURN 3.14159 / 2
    ELSE IF x = -1 THEN
        RETURN -3.14159 / 2
    ELSE
        result ← x
        // Simple approximation for small angles
        RETURN result
    END IF
END FUNCTION

FUNCTION ARCCOSINE(x : REAL) RETURNS REAL
    // Calculate arccosine
    RETURN 3.14159 / 2 - ARCSINE(x)
END FUNCTION

PROCEDURE Statistical()
    // Demonstrate statistical functions
    DECLARE data : ARRAY[1:10] OF REAL
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Statistical Functions ==="
    
    OUTPUT "Enter 10 numbers:"
    FOR i ← 1 TO 10
        OUTPUT "Number " + i + ": "
        INPUT data[i]
    NEXT i
    
    OUTPUT "Mean: " + ROUND(MEAN(data, 10), 4)
    OUTPUT "Variance: " + ROUND(VARIANCE(data, 10), 4)
    OUTPUT "Standard Deviation: " + ROUND(STANDARD_DEVIATION(data, 10), 4)
    OUTPUT "Sum: " + SUM(data, 10)
    OUTPUT "Product: " + PRODUCT(data, 10)
END PROCEDURE

FUNCTION MEAN(arr : ARRAY[1:10] OF REAL, size : INTEGER) RETURNS REAL
    // Calculate mean of array
    DECLARE sum : REAL
    DECLARE i : INTEGER
    
    sum ← 0
    FOR i ← 1 TO size
        sum ← sum + arr[i]
    NEXT i
    
    RETURN sum / size
END FUNCTION

FUNCTION VARIANCE(arr : ARRAY[1:10] OF REAL, size : INTEGER) RETURNS REAL
    // Calculate variance of array
    DECLARE mean : REAL
    DECLARE sumSquares : REAL
    DECLARE i : INTEGER
    
    mean ← MEAN(arr, size)
    sumSquares ← 0
    
    FOR i ← 1 TO size
        sumSquares ← sumSquares + (arr[i] - mean)²
    NEXT i
    
    RETURN sumSquares / size
END FUNCTION

FUNCTION STANDARD_DEVIATION(arr : ARRAY[1:10] OF REAL, size : INTEGER) RETURNS REAL
    // Calculate standard deviation
    RETURN SQUARE_ROOT(VARIANCE(arr, size))
END FUNCTION

FUNCTION SUM(arr : ARRAY[1:10] OF REAL, size : INTEGER) RETURNS REAL
    // Calculate sum of array
    DECLARE total : REAL
    DECLARE i : INTEGER
    
    total ← 0
    FOR i ← 1 TO size
        total ← total + arr[i]
    NEXT i
    
    RETURN total
END FUNCTION

FUNCTION PRODUCT(arr : ARRAY[1:10] OF REAL, size : INTEGER) RETURNS REAL
    // Calculate product of array
    DECLARE result : REAL
    DECLARE i : INTEGER
    
    result ← 1
    FOR i ← 1 TO size
        result ← result * arr[i]
    NEXT i
    
    RETURN result
END FUNCTION

PROCEDURE NumberTheory()
    // Demonstrate number theory functions
    DECLARE num : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Number Theory Functions ==="
    OUTPUT "Enter a positive integer: "
    INPUT num
    
    IF num > 0 THEN
        OUTPUT "Is " + num + " prime? " + IS_PRIME(num)
        OUTPUT "Number of factors: " + COUNT_FACTORS(num)
        OUTPUT "Sum of factors: " + SUM_FACTORS(num)
        OUTPUT "Is " + num + " perfect? " + IS_PERFECT(num)
        OUTPUT "Is " + num + " even? " + IS_EVEN(num)
        OUTPUT "Is " + num + " odd? " + IS_ODD(num)
        
        // Calculate GCD and LCM
        DECLARE num2 : INTEGER
        OUTPUT "Enter second number for GCD/LCM: "
        INPUT num2
        
        IF num2 > 0 THEN
            OUTPUT "GCD(" + num + ", " + num2 + "): " + GCD(num, num2)
            OUTPUT "LCM(" + num + ", " + num2 + "): " + LCM(num, num2)
        END IF
    ELSE
        OUTPUT "Please enter a positive integer"
    END IF
END PROCEDURE

FUNCTION IS_PRIME(n : INTEGER) RETURNS BOOLEAN
    // Check if number is prime
    DECLARE i : INTEGER
    
    IF n < 2 THEN
        RETURN FALSE
    ELSE IF n = 2 THEN
        RETURN TRUE
    ELSE IF n MOD 2 = 0 THEN
        RETURN FALSE
    ELSE
        FOR i ← 3 TO SQUARE_ROOT(n) STEP 2
            IF n MOD i = 0 THEN
                RETURN FALSE
            END IF
        NEXT i
        RETURN TRUE
    END IF
END FUNCTION

FUNCTION COUNT_FACTORS(n : INTEGER) RETURNS INTEGER
    // Count number of factors
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    
    count ← 0
    FOR i ← 1 TO n
        IF n MOD i = 0 THEN
            count ← count + 1
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

FUNCTION SUM_FACTORS(n : INTEGER) RETURNS INTEGER
    // Sum of all factors (excluding the number itself)
    DECLARE sum : INTEGER
    DECLARE i : INTEGER
    
    sum ← 0
    FOR i ← 1 TO n - 1
        IF n MOD i = 0 THEN
            sum ← sum + i
        END IF
    NEXT i
    
    RETURN sum
END FUNCTION

FUNCTION IS_PERFECT(n : INTEGER) RETURNS BOOLEAN
    // Check if number is perfect (sum of factors equals number)
    RETURN SUM_FACTORS(n) = n
END FUNCTION

FUNCTION IS_EVEN(n : INTEGER) RETURNS BOOLEAN
    // Check if number is even
    RETURN n MOD 2 = 0
END FUNCTION

FUNCTION IS_ODD(n : INTEGER) RETURNS BOOLEAN
    // Check if number is odd
    RETURN n MOD 2 = 1
END FUNCTION

FUNCTION GCD(a : INTEGER, b : INTEGER) RETURNS INTEGER
    // Calculate greatest common divisor using Euclidean algorithm
    DECLARE temp : INTEGER
    
    WHILE b ≠ 0
        temp ← b
        b ← a MOD b
        a ← temp
    END WHILE
    
    RETURN a
END FUNCTION

FUNCTION LCM(a : INTEGER, b : INTEGER) RETURNS INTEGER
    // Calculate least common multiple
    RETURN (a * b) / GCD(a, b)
END FUNCTION

/*
Expected Output:
=== Mathematical Function Library ===
1. Basic arithmetic functions
2. Power and root functions
3. Trigonometric functions
4. Statistical functions
5. Number theory functions
Enter your choice (1-5): 1

=== Basic Arithmetic Functions ===
Enter first number: 15
Enter second number: 7
Addition: 15 + 7 = 22
Subtraction: 15 - 7 = 8
Multiplication: 15 × 7 = 105
Division: 15 ÷ 7 = 2.1429
Modulo: 15 MOD 7 = 1
Absolute value of 15: 15
Absolute value of 7: 7
Maximum: 15
Minimum: 7

Function library demonstration complete!

Complexity Analysis:
- Time Complexity: Varies by function (O(1) to O(n))
- Space Complexity: O(1) - constant extra space
- Mathematical Functions: Comprehensive library of common operations
*/ 
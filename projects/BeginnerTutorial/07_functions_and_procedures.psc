// Tutorial 7: Functions and Procedures
// Learn how to organize your code into reusable blocks

// Functions and procedures help us organize code and avoid repetition
// A PROCEDURE does something (like printing or calculating)
// A FUNCTION does something AND returns a value

// Simple procedure - just does an action
PROCEDURE SayHello()
    PRINT "Hello from the procedure!"
    PRINT "Procedures are great for organizing code."
ENDPROCEDURE

// Procedure with parameters - we can pass information to it
PROCEDURE Greet(name : STRING)
    PRINT "Hello, " + name + "! Nice to meet you."
ENDPROCEDURE

// Procedure with multiple parameters
PROCEDURE PrintRectangle(width : INTEGER, height : INTEGER)
    DECLARE i, j : INTEGER
    FOR i ← 1 TO height
        FOR j ← 1 TO width
            PRINT "*"
        NEXT j
        PRINT ""  // New line
    NEXT i
ENDPROCEDURE

// Function - returns a value
FUNCTION AddNumbers(a : INTEGER, b : INTEGER) RETURNS INTEGER
    DECLARE result : INTEGER
    result ← a + b
    RETURN result
ENDFUNCTION

// Function to calculate area of a circle
FUNCTION CircleArea(radius : REAL) RETURNS REAL
    DECLARE area : REAL
    area ← 3.14159 * radius * radius
    RETURN area
ENDFUNCTION

// Function to check if a number is even
FUNCTION IsEven(number : INTEGER) RETURNS BOOLEAN
    IF number MOD 2 = 0 THEN
        RETURN TRUE
    ELSE
        RETURN FALSE
    ENDIF
ENDFUNCTION

// Function to find the maximum of two numbers
FUNCTION Maximum(x : INTEGER, y : INTEGER) RETURNS INTEGER
    IF x > y THEN
        RETURN x
    ELSE
        RETURN y
    ENDIF
ENDFUNCTION

// Now let's use our procedures and functions!

// Calling procedures
PRINT "=== Testing Procedures ==="
CALL SayHello()

PRINT ""
CALL Greet("Alice")
CALL Greet("Bob")

PRINT ""
PRINT "Drawing a 4x3 rectangle:"
CALL PrintRectangle(4, 3)

// Using functions
PRINT ""
PRINT "=== Testing Functions ==="

DECLARE sum, num1, num2 : INTEGER
num1 ← 15
num2 ← 25
sum ← AddNumbers(num1, num2)
PRINT num1 + " + " + num2 + " = " + sum

DECLARE radius, area : REAL
radius ← 5.0
area ← CircleArea(radius)
PRINT "Area of circle with radius " + radius + " is " + area

DECLARE test_number : INTEGER
test_number ← 8
IF IsEven(test_number) THEN
    PRINT test_number + " is even"
ELSE
    PRINT test_number + " is odd"
ENDIF

DECLARE max_value : INTEGER
max_value ← Maximum(42, 37)
PRINT "Maximum of 42 and 37 is: " + max_value

// Interactive example using functions
PRINT ""
PRINT "=== Interactive Calculator ==="

DECLARE choice : INTEGER
DECLARE x, y, result : REAL

PRINT "Enter first number:"
INPUT x
PRINT "Enter second number:"
INPUT y

PRINT "Choose operation:"
PRINT "1. Add"
PRINT "2. Find maximum"
PRINT "3. Calculate circle area (uses first number as radius)"
INPUT choice

IF choice = 1 THEN
    result ← AddNumbers(x, y)
    PRINT "Result: " + result
ELSE
    IF choice = 2 THEN
        result ← Maximum(x, y)
        PRINT "Maximum: " + result
    ELSE
        IF choice = 3 THEN
            result ← CircleArea(x)
            PRINT "Circle area: " + result
        ELSE
            PRINT "Invalid choice"
        ENDIF
    ENDIF
ENDIF

// Recursive function example - factorial
FUNCTION Factorial(n : INTEGER) RETURNS INTEGER
    IF n <= 1 THEN
        RETURN 1
    ELSE
        RETURN n * Factorial(n - 1)
    ENDIF
ENDFUNCTION

PRINT ""
PRINT "=== Factorial Example ==="
DECLARE fact_input, fact_result : INTEGER
PRINT "Enter a number for factorial calculation:"
INPUT fact_input
fact_result ← Factorial(fact_input)
PRINT fact_input + "! = " + fact_result

// Benefits of functions and procedures:
// 1. Code reuse - write once, use many times
// 2. Organization - break complex problems into smaller parts
// 3. Testing - easier to test small pieces
// 4. Maintenance - changes in one place affect everywhere it's used
// 5. Readability - makes code easier to understand

// Tips:
// - Use procedures for actions (printing, drawing, etc.)
// - Use functions for calculations that return values
// - Give meaningful names to your functions and procedures
// - Keep them focused on one specific task 
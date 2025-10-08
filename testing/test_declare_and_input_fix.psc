// Test file to verify both DECLARE and PRINT/INPUT fixes work
// This tests multiple variable declarations and PRINT statements with INPUT

// Test multiple variable declarations in one statement
DECLARE num1, num2, result : INTEGER
DECLARE firstName, lastName : STRING

PRINT "Testing multiple variable declarations..."
PRINT "Variables declared successfully!"
PRINT ""

// Test PRINT statements before INPUT
PRINT "Enter the first number:"
INPUT num1

PRINT "Enter the second number:"
INPUT num2

// Test calculations and output
result ← num1 + num2
PRINT "The sum of " + num1 + " and " + num2 + " is " + result

PRINT ""
PRINT "Now let's test string variables..."
PRINT "Enter your first name:"
INPUT firstName

PRINT "Enter your last name:"
INPUT lastName

PRINT "Hello, " + firstName + " " + lastName + "!"
PRINT ""
PRINT "All tests completed successfully!"

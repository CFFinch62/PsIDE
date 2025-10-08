// Tutorial 3: Math and Calculations
// Learn how to perform mathematical operations

// Let's declare some variables for our calculations
DECLARE num1, num2, result : INTEGER
DECLARE price, tax, total : REAL

// Basic arithmetic operations
num1 ← 15
num2 ← 4

PRINT "Let's do some math with " + num1 + " and " + num2

// Addition
result ← num1 + num2
PRINT num1 + " + " + num2 + " = " + result

// Subtraction
result ← num1 - num2
PRINT num1 + " - " + num2 + " = " + result

// Multiplication
result ← num1 * num2
PRINT num1 + " * " + num2 + " = " + result

// Division (gives a decimal result)
DECLARE decimal_result : REAL
decimal_result ← num1 / num2
PRINT num1 + " / " + num2 + " = " + decimal_result

// Integer division (DIV) - gives whole number result
result ← num1 DIV num2
PRINT num1 + " DIV " + num2 + " = " + result

// Modulo (MOD) - gives the remainder after division
result ← num1 MOD num2
PRINT num1 + " MOD " + num2 + " = " + result

// Exponentiation (power)
result ← num1 ^ 2
PRINT num1 + " ^ 2 = " + result

PRINT ""  // Empty line for spacing

// Real-world example: calculating tax
price ← 29.99
tax ← 0.08  // 8% tax rate

total ← price + (price * tax)
PRINT "Price: $" + price
PRINT "Tax rate: " + (tax * 100) + "%"
PRINT "Total with tax: $" + total

PRINT ""

// Interactive calculator
PRINT "Let's build a simple calculator!"
PRINT "Enter the first number:"
INPUT num1

PRINT "Enter the second number:"
INPUT num2

PRINT "Results:"
PRINT num1 + " + " + num2 + " = " + (num1 + num2)
PRINT num1 + " - " + num2 + " = " + (num1 - num2)
PRINT num1 + " * " + num2 + " = " + (num1 * num2)
PRINT num1 + " / " + num2 + " = " + (num1 / num2)

// Order of operations matters! Use parentheses to be clear
DECLARE a, b, c : INTEGER
a ← 2
b ← 3
c ← 4

PRINT "Order of operations example:"
PRINT "2 + 3 * 4 = " + (a + b * c)      // Multiplication first: 2 + 12 = 14
PRINT "(2 + 3) * 4 = " + ((a + b) * c)  // Parentheses first: 5 * 4 = 20 
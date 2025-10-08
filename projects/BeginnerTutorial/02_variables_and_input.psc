// Tutorial 2: Variables and User Input
// Learn how to store information and get input from users

// Variables are like boxes that store information
// First, we DECLARE a variable and tell the computer what type it is

DECLARE name : STRING
DECLARE age : INTEGER
DECLARE height : REAL

// Now let's put some values in our variables
name ← "Alice"          // The ← symbol means "assign" or "put into"
age ← 16
height ← 1.65

// We can also use = for assignment
name = "Bob"
age = 17

// Let's display what's in our variables
PRINT "Name: " + name
PRINT "Age: " + age
PRINT "Height: " + height + " meters"

// The + symbol joins (concatenates) text together

// Now let's get input from the user
PRINT "What is your name?"
INPUT name              // This waits for the user to type something

PRINT "How old are you?"
INPUT age

PRINT "What is your height in meters?"
INPUT height

// Display the information we collected
PRINT ""                // Print an empty line for spacing
PRINT "Nice to meet you, " + name + "!"
PRINT "You are " + age + " years old."
PRINT "Your height is " + height + " meters."

// Data types we've used:
// STRING - text like "Hello" or "Alice"
// INTEGER - whole numbers like 5, 17, -3
// REAL - decimal numbers like 3.14, 1.65, -2.5

// Try running this program and entering your own information! 
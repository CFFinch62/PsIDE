// Tutorial 4: Making Decisions with IF Statements
// Learn how to make your programs respond to different situations

// Programs often need to make decisions based on conditions
// We use IF statements to do this

DECLARE age : INTEGER
DECLARE temperature : REAL
DECLARE password : STRING

// Simple IF statement
age ← 16
PRINT "Your age is: " + age

IF age >= 18 THEN
    PRINT "You are an adult!"
ENDIF

// IF-ELSE statement
IF age >= 18 THEN
    PRINT "You can vote!"
ELSE
    PRINT "You cannot vote yet."
ENDIF

// Comparison operators we can use:
// =  equal to
// <> not equal to  
// <  less than
// >  greater than
// <= less than or equal to
// >= greater than or equal to

// Let's get user input and make decisions
PRINT ""
PRINT "What is your age?"
INPUT age

IF age < 13 THEN
    PRINT "You are a child."
ELSE
    IF age < 20 THEN
        PRINT "You are a teenager."
    ELSE
        IF age < 65 THEN
            PRINT "You are an adult."
        ELSE
            PRINT "You are a senior citizen."
        ENDIF
    ENDIF
ENDIF

// Weather example
PRINT ""
PRINT "What is the temperature today? (in Celsius)"
INPUT temperature

IF temperature < 0 THEN
    PRINT "It's freezing! Wear a heavy coat."
ELSE
    IF temperature < 15 THEN
        PRINT "It's cold. Wear a jacket."
    ELSE
        IF temperature < 25 THEN
            PRINT "Nice weather! A light sweater should be fine."
        ELSE
            PRINT "It's warm! T-shirt weather."
        ENDIF
    ENDIF
ENDIF

// Logical operators: AND, OR, NOT
DECLARE has_umbrella : BOOLEAN
DECLARE is_raining : BOOLEAN

is_raining ← TRUE
has_umbrella ← FALSE

// Using AND - both conditions must be true
IF is_raining AND has_umbrella THEN
    PRINT "You can go outside safely."
ENDIF

// Using OR - at least one condition must be true
IF is_raining OR temperature < 5 THEN
    PRINT "Maybe stay inside today."
ENDIF

// Using NOT - reverses true/false
IF NOT has_umbrella THEN
    PRINT "You should bring an umbrella."
ENDIF

// Password checker example
PRINT ""
PRINT "Enter the secret password:"
INPUT password

IF password = "secret123" THEN
    PRINT "Access granted! Welcome!"
ELSE
    PRINT "Access denied. Wrong password."
ENDIF

// Number guessing game
DECLARE secret_number, guess : INTEGER
secret_number ← 7

PRINT ""
PRINT "I'm thinking of a number between 1 and 10."
PRINT "Can you guess it?"
INPUT guess

IF guess = secret_number THEN
    PRINT "Congratulations! You guessed it!"
ELSE
    IF guess < secret_number THEN
        PRINT "Too low! The number was " + secret_number
    ELSE
        PRINT "Too high! The number was " + secret_number
    ENDIF
ENDIF 
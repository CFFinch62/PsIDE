// Tutorial 9: CASE Statements
// Learn how to handle multiple choices elegantly

// CASE statements are perfect when you have many possible values to check
// They're cleaner and easier to read than lots of IF-ELSE statements

DECLARE choice, day_number, grade_number : INTEGER
DECLARE grade_letter : CHAR
DECLARE menu_option : STRING

// Simple CASE example - days of the week
PRINT "Enter a number (1-7) for day of the week:"
INPUT day_number

CASE OF day_number
    1 : PRINT "Monday - Start of the work week!"
    2 : PRINT "Tuesday - Getting into the groove"
    3 : PRINT "Wednesday - Hump day!"
    4 : PRINT "Thursday - Almost there"
    5 : PRINT "Friday - TGIF!"
    6 : PRINT "Saturday - Weekend fun!"
    7 : PRINT "Sunday - Rest day"
    OTHERWISE : PRINT "Invalid day number! Please enter 1-7."
ENDCASE

PRINT ""

// CASE with character values - grade system
PRINT "Enter a grade letter (A, B, C, D, F):"
INPUT grade_letter

CASE OF grade_letter
    'A' : PRINT "Excellent! Grade: 90-100%"
    'B' : PRINT "Good work! Grade: 80-89%"
    'C' : PRINT "Average. Grade: 70-79%"
    'D' : PRINT "Below average. Grade: 60-69%"
    'F' : PRINT "Failing. Grade: Below 60%"
    OTHERWISE : PRINT "Invalid grade letter!"
ENDCASE

PRINT ""

// Menu system using CASE
PRINT "=== Simple Calculator Menu ==="
PRINT "1. Addition"
PRINT "2. Subtraction"
PRINT "3. Multiplication"
PRINT "4. Division"
PRINT "5. Exit"
PRINT "Enter your choice (1-5):"
INPUT choice

DECLARE num1, num2, result : REAL

CASE OF choice
    1 : 
        PRINT "Enter first number:"
        INPUT num1
        PRINT "Enter second number:"
        INPUT num2
        result ← num1 + num2
        PRINT "Result: " + num1 + " + " + num2 + " = " + result
    
    2 : 
        PRINT "Enter first number:"
        INPUT num1
        PRINT "Enter second number:"
        INPUT num2
        result ← num1 - num2
        PRINT "Result: " + num1 + " - " + num2 + " = " + result
    
    3 : 
        PRINT "Enter first number:"
        INPUT num1
        PRINT "Enter second number:"
        INPUT num2
        result ← num1 * num2
        PRINT "Result: " + num1 + " * " + num2 + " = " + result
    
    4 : 
        PRINT "Enter first number:"
        INPUT num1
        PRINT "Enter second number:"
        INPUT num2
        IF num2 <> 0 THEN
            result ← num1 / num2
            PRINT "Result: " + num1 + " / " + num2 + " = " + result
        ELSE
            PRINT "Error: Cannot divide by zero!"
        ENDIF
    
    5 : 
        PRINT "Goodbye!"
    
    OTHERWISE : 
        PRINT "Invalid choice! Please select 1-5."
ENDCASE

PRINT ""

// Season checker
DECLARE month : INTEGER
PRINT "Enter month number (1-12):"
INPUT month

CASE OF month
    12, 1, 2 : PRINT "Winter - Bundle up!"
    3, 4, 5 : PRINT "Spring - Flowers are blooming!"
    6, 7, 8 : PRINT "Summer - Time for vacation!"
    9, 10, 11 : PRINT "Autumn - Leaves are falling!"
    OTHERWISE : PRINT "Invalid month number!"
ENDCASE

PRINT ""

// Traffic light system
DECLARE light_color : STRING
PRINT "Enter traffic light color (red, yellow, green):"
INPUT light_color

CASE OF light_color
    "red" : PRINT "STOP! Do not proceed."
    "yellow" : PRINT "CAUTION! Prepare to stop."
    "green" : PRINT "GO! Proceed safely."
    OTHERWISE : PRINT "Invalid color! Traffic lights are red, yellow, or green."
ENDCASE

PRINT ""

// Grade point calculator
PRINT "Enter numeric grade (0-100):"
INPUT grade_number

// Using ranges in CASE (conceptual - may need adaptation)
CASE OF grade_number
    90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100 : 
        PRINT "Letter grade: A"
        PRINT "GPA: 4.0"
    
    80, 81, 82, 83, 84, 85, 86, 87, 88, 89 : 
        PRINT "Letter grade: B"
        PRINT "GPA: 3.0"
    
    70, 71, 72, 73, 74, 75, 76, 77, 78, 79 : 
        PRINT "Letter grade: C"
        PRINT "GPA: 2.0"
    
    60, 61, 62, 63, 64, 65, 66, 67, 68, 69 : 
        PRINT "Letter grade: D"
        PRINT "GPA: 1.0"
    
    OTHERWISE : 
        IF grade_number >= 0 AND grade_number < 60 THEN
            PRINT "Letter grade: F"
            PRINT "GPA: 0.0"
        ELSE
            PRINT "Invalid grade! Enter 0-100."
        ENDIF
ENDCASE

PRINT ""

// Animal sound game
DECLARE animal : STRING
PRINT "Enter an animal name:"
INPUT animal

CASE OF animal
    "dog" : PRINT "Woof! Woof!"
    "cat" : PRINT "Meow! Meow!"
    "cow" : PRINT "Moo! Moo!"
    "pig" : PRINT "Oink! Oink!"
    "sheep" : PRINT "Baa! Baa!"
    "duck" : PRINT "Quack! Quack!"
    "horse" : PRINT "Neigh! Neigh!"
    OTHERWISE : PRINT "I don't know what sound that animal makes!"
ENDCASE

// When to use CASE vs IF-ELSE:
// 
// Use CASE when:
// - You're comparing ONE variable against many possible values
// - You have 3 or more possible values to check
// - The values are discrete (specific numbers, characters, strings)
// - You want cleaner, more readable code
//
// Use IF-ELSE when:
// - You need complex conditions (ranges, multiple variables)
// - You're using logical operators (AND, OR, NOT)
// - You have only 2 possible outcomes
// - You need different types of comparisons

PRINT ""
PRINT "CASE statements make multiple-choice decisions much cleaner!"
PRINT "They're perfect for menus, grade systems, and category selection." 
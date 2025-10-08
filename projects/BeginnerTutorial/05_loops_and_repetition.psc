// Tutorial 5: Loops and Repetition
// Learn how to make your programs repeat actions

// Sometimes we want to repeat the same action multiple times
// Instead of writing the same code over and over, we use loops!

DECLARE i, count, number : INTEGER
DECLARE answer : STRING

// FOR loop - when you know how many times to repeat
PRINT "Counting from 1 to 5:"
FOR i ← 1 TO 5
    PRINT "Count: " + i
NEXT i

PRINT ""

// FOR loop with STEP - counting by different amounts
PRINT "Counting by 2s from 0 to 10:"
FOR i ← 0 TO 10 STEP 2
    PRINT i
NEXT i

PRINT ""

// Counting backwards
PRINT "Countdown from 5 to 1:"
FOR i ← 5 TO 1 STEP -1
    PRINT i
NEXT i
PRINT "Blast off!"

PRINT ""

// WHILE loop - repeat while a condition is true
count ← 1
PRINT "Using WHILE loop to count to 3:"
WHILE count <= 3 DO
    PRINT "Count: " + count
    count ← count + 1  // Very important! Update the variable
ENDWHILE

PRINT ""

// REPEAT-UNTIL loop - repeat until a condition becomes true
count ← 1
PRINT "Using REPEAT-UNTIL loop:"
REPEAT
    PRINT "Attempt: " + count
    count ← count + 1
UNTIL count > 3

PRINT ""

// Practical example: Multiplication table
PRINT "Enter a number for its multiplication table:"
INPUT number

PRINT "Multiplication table for " + number + ":"
FOR i ← 1 TO 10
    PRINT number + " x " + i + " = " + (number * i)
NEXT i

PRINT ""

// Interactive example: Keep asking until correct answer
PRINT "What is 7 + 5? (Type 'quit' to exit)"
REPEAT
    INPUT answer
    IF answer = "12" THEN
        PRINT "Correct! Well done."
    ELSE
        IF answer = "quit" THEN
            PRINT "Goodbye!"
        ELSE
            PRINT "Try again! What is 7 + 5?"
        ENDIF
    ENDIF
UNTIL answer = 12 OR answer = "quit"

PRINT ""

// Nested loops - loops inside loops
PRINT "Creating a simple pattern:"
FOR i ← 1 TO 3
    PRINT "Row " + i + ": "
    FOR j ← 1 TO 4
        PRINT "*"  // This will print 4 stars
    NEXT j
    PRINT ""  // New line after each row
NEXT i

PRINT ""

// Sum calculator using a loop
DECLARE total, input_number : INTEGER
total ← 0
count ← 0

PRINT "Enter numbers to add up (enter 0 to stop):"
REPEAT
    INPUT input_number
    IF input_number <> 0 THEN
        total ← total + input_number
        count ← count + 1
        PRINT "Running total: " + total
    ENDIF
UNTIL input_number = 0

PRINT "You entered " + count + " numbers."
PRINT "The total sum is: " + total

// Important loop tips:
// 1. Make sure your loop will eventually end!
// 2. Update your counter variables inside the loop
// 3. Use FOR when you know how many times to repeat
// 4. Use WHILE when you want to check the condition first
// 5. Use REPEAT-UNTIL when you want to run at least once 
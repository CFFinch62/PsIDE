// Tutorial 6: Arrays and Lists
// Learn how to store and work with multiple pieces of data

// An array is like a row of boxes, each holding one piece of data
// Each box has a number (index) so we can find it

// Declaring an array - we specify the range of indices
DECLARE scores : ARRAY[1:5] OF INTEGER
DECLARE names : ARRAY[1:3] OF STRING
DECLARE temperatures : ARRAY[0:6] OF REAL  // 7 days of the week

// Putting values into array elements
scores[1] ← 85
scores[2] ← 92
scores[3] ← 78
scores[4] ← 96
scores[5] ← 88

// We can also assign values to arrays in other ways
names[1] ← "Alice"
names[2] ← "Bob"
names[3] ← "Charlie"

// Displaying array contents
PRINT "Test scores:"
FOR i ← 1 TO 5
    PRINT "Student " + i + ": " + scores[i]
NEXT i

PRINT ""
PRINT "Student names:"
FOR i ← 1 TO 3
    PRINT "Name " + i + ": " + names[i]
NEXT i

PRINT ""

// Getting array values from user input
PRINT "Enter temperatures for each day of the week:"
FOR i ← 0 TO 6
    PRINT "Day " + (i + 1) + " temperature:"
    INPUT temperatures[i]
NEXT i

// Finding the highest temperature
DECLARE highest : REAL
highest ← temperatures[0]  // Start with the first temperature

FOR i ← 1 TO 6
    IF temperatures[i] > highest THEN
        highest ← temperatures[i]
    ENDIF
NEXT i

PRINT "The highest temperature was: " + highest

// Finding the average temperature
DECLARE total : REAL
total ← 0

FOR i ← 0 TO 6
    total ← total + temperatures[i]
NEXT i

DECLARE average : REAL
average ← total / 7
PRINT "The average temperature was: " + average

PRINT ""

// Searching for a value in an array
DECLARE search_score, found_position : INTEGER
DECLARE found : BOOLEAN

PRINT "Enter a score to search for:"
INPUT search_score

found ← FALSE
found_position ← 0

FOR i ← 1 TO 5
    IF scores[i] = search_score THEN
        found ← TRUE
        found_position ← i
    ENDIF
NEXT i

IF found THEN
    PRINT "Score " + search_score + " found at position " + found_position
ELSE
    PRINT "Score " + search_score + " not found in the array"
ENDIF

PRINT ""

// Sorting an array (simple bubble sort)
DECLARE numbers : ARRAY[1:4] OF INTEGER
DECLARE temp : INTEGER

// Fill array with some numbers
numbers[1] ← 64
numbers[2] ← 34
numbers[3] ← 25
numbers[4] ← 12

PRINT "Original array:"
FOR i ← 1 TO 4
    PRINT numbers[i]
NEXT i

// Bubble sort algorithm
FOR i ← 1 TO 3  // We need 3 passes for 4 elements
    FOR j ← 1 TO 3  // Compare adjacent elements
        IF numbers[j] > numbers[j + 1] THEN
            // Swap the elements
            temp ← numbers[j]
            numbers[j] ← numbers[j + 1]
            numbers[j + 1] ← temp
        ENDIF
    NEXT j
NEXT i

PRINT "Sorted array:"
FOR i ← 1 TO 4
    PRINT numbers[i]
NEXT i

PRINT ""

// Two-dimensional array (like a table)
DECLARE grid : ARRAY[1:3, 1:3] OF INTEGER

// Fill a 3x3 grid with numbers
FOR row ← 1 TO 3
    FOR col ← 1 TO 3
        grid[row, col] ← row * col
    NEXT col
NEXT row

// Display the grid
PRINT "Multiplication grid:"
FOR row ← 1 TO 3
    FOR col ← 1 TO 3
        PRINT grid[row, col] + " "
    NEXT col
    PRINT ""  // New line after each row
NEXT row

// Array tips:
// 1. Array indices start from the number you specify (can be 0 or 1)
// 2. Always stay within the array bounds (don't access index 6 in a 1:5 array)
// 3. Use loops to process arrays efficiently
// 4. Arrays are great for storing related data together 
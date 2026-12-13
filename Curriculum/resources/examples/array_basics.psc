PROGRAM ArrayBasics
    // Demonstrate basic array operations
    // Demonstrates: Array declaration, Initialization, Access, Modification
    
    DECLARE numbers : ARRAY[1:10] OF INTEGER
    DECLARE names : ARRAY[1:5] OF STRING
    DECLARE scores : ARRAY[1:8] OF REAL
    DECLARE i : INTEGER
    
    OUTPUT "=== Array Basics Demonstration ==="
    
    // Initialize integer array
    OUTPUT ""
    OUTPUT "1. Integer Array Operations:"
    FOR i ← 1 TO 10
        numbers[i] ← i * 2
    NEXT i
    
    OUTPUT "Array initialized with even numbers:"
    FOR i ← 1 TO 10
        OUTPUT numbers[i] + " "
    NEXT i
    OUTPUT ""
    
    // Modify specific elements
    numbers[3] ← 99
    numbers[7] ← numbers[7] + 10
    OUTPUT "After modifications:"
    FOR i ← 1 TO 10
        OUTPUT numbers[i] + " "
    NEXT i
    OUTPUT ""
    
    // Initialize string array
    OUTPUT ""
    OUTPUT "2. String Array Operations:"
    names[1] ← "Alice"
    names[2] ← "Bob"
    names[3] ← "Charlie"
    names[4] ← "Diana"
    names[5] ← "Eve"
    
    OUTPUT "Names array:"
    FOR i ← 1 TO 5
        OUTPUT "Position " + i + ": " + names[i]
    NEXT i
    
    // String concatenation
    OUTPUT "First and last names combined: " + names[1] + " and " + names[5]
    
    // Initialize real array
    OUTPUT ""
    OUTPUT "3. Real Array Operations:"
    FOR i ← 1 TO 8
        scores[i] ← RANDOM(60, 100)
    NEXT i
    
    OUTPUT "Random scores:"
    FOR i ← 1 TO 8
        OUTPUT "Student " + i + ": " + ROUND(scores[i], 1)
    NEXT i
    
    // Array statistics
    DECLARE sum : REAL
    DECLARE average : REAL
    DECLARE max, min : REAL
    
    sum ← 0
    max ← scores[1]
    min ← scores[1]
    
    FOR i ← 1 TO 8
        sum ← sum + scores[i]
        IF scores[i] > max THEN
            max ← scores[i]
        END IF
        IF scores[i] < min THEN
            min ← scores[i]
        END IF
    NEXT i
    
    average ← sum / 8
    
    OUTPUT ""
    OUTPUT "Score Statistics:"
    OUTPUT "Average: " + ROUND(average, 2)
    OUTPUT "Highest: " + max
    OUTPUT "Lowest: " + min
    OUTPUT "Range: " + (max - min)
    
    // Array copying
    OUTPUT ""
    OUTPUT "4. Array Copying:"
    DECLARE copy : ARRAY[1:10] OF INTEGER
    
    OUTPUT "Copying numbers array to copy array:"
    FOR i ← 1 TO 10
        copy[i] ← numbers[i]
    NEXT i
    
    OUTPUT "Original array:"
    FOR i ← 1 TO 10
        OUTPUT numbers[i] + " "
    NEXT i
    OUTPUT ""
    
    OUTPUT "Copied array:"
    FOR i ← 1 TO 10
        OUTPUT copy[i] + " "
    NEXT i
    OUTPUT ""
    
    // Array reversal
    OUTPUT ""
    OUTPUT "5. Array Reversal:"
    DECLARE reversed : ARRAY[1:10] OF INTEGER
    
    FOR i ← 1 TO 10
        reversed[i] ← numbers[11 - i]
    NEXT i
    
    OUTPUT "Original array:"
    FOR i ← 1 TO 10
        OUTPUT numbers[i] + " "
    NEXT i
    OUTPUT ""
    
    OUTPUT "Reversed array:"
    FOR i ← 1 TO 10
        OUTPUT reversed[i] + " "
    NEXT i
    OUTPUT ""
    
    // Array searching
    OUTPUT ""
    OUTPUT "6. Array Searching:"
    DECLARE searchValue : INTEGER
    DECLARE found : BOOLEAN
    DECLARE position : INTEGER
    
    searchValue ← 99
    found ← FALSE
    position ← 0
    
    FOR i ← 1 TO 10
        IF numbers[i] = searchValue THEN
            found ← TRUE
            position ← i
            BREAK
        END IF
    NEXT i
    
    IF found THEN
        OUTPUT "Value " + searchValue + " found at position " + position
    ELSE
        OUTPUT "Value " + searchValue + " not found in array"
    END IF
    
    OUTPUT "Array basics demonstration complete!"
END PROGRAM

/*
Expected Output:
=== Array Basics Demonstration ===

1. Integer Array Operations:
Array initialized with even numbers:
2 4 6 8 10 12 14 16 18 20 
After modifications:
2 4 99 8 10 12 24 16 18 20 

2. String Array Operations:
Names array:
Position 1: Alice
Position 2: Bob
Position 3: Charlie
Position 4: Diana
Position 5: Eve
First and last names combined: Alice and Eve

3. Real Array Operations:
Random scores:
Student 1: 87.3
Student 2: 92.1
Student 3: 78.9
Student 4: 95.6
Student 5: 83.2
Student 6: 89.7
Student 7: 91.4
Student 8: 76.8

Score Statistics:
Average: 86.88
Highest: 95.6
Lowest: 76.8
Range: 18.8

4. Array Copying:
Copying numbers array to copy array:
Original array:
2 4 99 8 10 12 24 16 18 20 
Copied array:
2 4 99 8 10 12 24 16 18 20 

5. Array Reversal:
Original array:
2 4 99 8 10 12 24 16 18 20 
Reversed array:
20 18 16 24 12 10 8 99 4 2 

6. Array Searching:
Value 99 found at position 3
Array basics demonstration complete!

Complexity Analysis:
- Time Complexity: O(n) for array operations
- Space Complexity: O(n) - stores arrays in memory
- Array Operations: Initialization, modification, copying, reversal, searching
*/ 
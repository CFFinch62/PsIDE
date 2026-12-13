PROGRAM MultiplicationTable
    // Generate multiplication tables with various options
    // Demonstrates: Nested loops, Table formatting, User input
    
    DECLARE tableSize : INTEGER
    DECLARE startNumber : INTEGER
    DECLARE i, j : INTEGER
    DECLARE choice : INTEGER
    
    OUTPUT "=== Multiplication Table Generator ==="
    OUTPUT "1. Standard 10x10 table"
    OUTPUT "2. Custom size table"
    OUTPUT "3. Specific number table"
    OUTPUT "4. Range of tables"
    OUTPUT "Enter your choice (1-4): "
    INPUT choice
    
    CASE OF choice
        1 : CALL StandardTable()
        2 : CALL CustomTable()
        3 : CALL SpecificTable()
        4 : CALL RangeTable()
        OTHERWISE : OUTPUT "Invalid choice! Using standard table."
                   CALL StandardTable()
    END CASE
    
    OUTPUT "Table generation complete!"
END PROGRAM

PROCEDURE StandardTable()
    // Generate standard 10x10 multiplication table
    DECLARE i, j : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Standard 10x10 Multiplication Table ==="
    
    // Print header row
    OUTPUT "   "  // Spacing for alignment
    FOR j ← 1 TO 10
        IF j < 10 THEN
            OUTPUT " " + j + " "
        ELSE
            OUTPUT j + " "
        END IF
    NEXT j
    OUTPUT ""
    
    // Print separator line
    OUTPUT "   "
    FOR j ← 1 TO 10
        OUTPUT "---"
    NEXT j
    OUTPUT ""
    
    // Print table body
    FOR i ← 1 TO 10
        // Print row header
        IF i < 10 THEN
            OUTPUT " " + i + " |"
        ELSE
            OUTPUT i + " |"
        END IF
        
        // Print multiplication results
        FOR j ← 1 TO 10
            IF (i * j) < 10 THEN
                OUTPUT " " + (i * j) + " "
            ELSE IF (i * j) < 100 THEN
                OUTPUT " " + (i * j)
            ELSE
                OUTPUT (i * j)
            END IF
        NEXT j
        OUTPUT ""
    NEXT i
END PROCEDURE

PROCEDURE CustomTable()
    // Generate custom size multiplication table
    DECLARE size : INTEGER
    DECLARE i, j : INTEGER
    
    OUTPUT ""
    OUTPUT "Enter table size (1-15): "
    INPUT size
    
    IF size < 1 OR size > 15 THEN
        OUTPUT "Invalid size! Using size 10."
        size ← 10
    END IF
    
    OUTPUT "=== " + size + "x" + size + " Multiplication Table ==="
    
    // Print header row
    OUTPUT "   "
    FOR j ← 1 TO size
        IF j < 10 THEN
            OUTPUT " " + j + " "
        ELSE
            OUTPUT j + " "
        END IF
    NEXT j
    OUTPUT ""
    
    // Print separator line
    OUTPUT "   "
    FOR j ← 1 TO size
        OUTPUT "---"
    NEXT j
    OUTPUT ""
    
    // Print table body
    FOR i ← 1 TO size
        // Print row header
        IF i < 10 THEN
            OUTPUT " " + i + " |"
        ELSE
            OUTPUT i + " |"
        END IF
        
        // Print multiplication results
        FOR j ← 1 TO size
            IF (i * j) < 10 THEN
                OUTPUT " " + (i * j) + " "
            ELSE IF (i * j) < 100 THEN
                OUTPUT " " + (i * j)
            ELSE
                OUTPUT (i * j)
            END IF
        NEXT j
        OUTPUT ""
    NEXT i
END PROCEDURE

PROCEDURE SpecificTable()
    // Generate multiplication table for a specific number
    DECLARE number : INTEGER
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "Enter a number for its multiplication table (1-20): "
    INPUT number
    
    IF number < 1 OR number > 20 THEN
        OUTPUT "Invalid number! Using 7."
        number ← 7
    END IF
    
    OUTPUT "=== Multiplication Table for " + number + " ==="
    
    FOR i ← 1 TO 12
        OUTPUT number + " x " + i + " = " + (number * i)
    NEXT i
END PROCEDURE

PROCEDURE RangeTable()
    // Generate multiplication tables for a range of numbers
    DECLARE startNum, endNum : INTEGER
    DECLARE i, j : INTEGER
    
    OUTPUT ""
    OUTPUT "Enter start number (1-10): "
    INPUT startNum
    OUTPUT "Enter end number (" + startNum + "-15): "
    INPUT endNum
    
    IF startNum < 1 OR startNum > 10 THEN
        startNum ← 1
    END IF
    IF endNum < startNum OR endNum > 15 THEN
        endNum ← startNum + 4
    END IF
    
    OUTPUT "=== Multiplication Tables " + startNum + " to " + endNum + " ==="
    
    FOR i ← startNum TO endNum
        OUTPUT ""
        OUTPUT "Table for " + i + ":"
        FOR j ← 1 TO 12
            OUTPUT "  " + i + " x " + j + " = " + (i * j)
        NEXT j
    NEXT i
END PROCEDURE

/*
Expected Output:
=== Multiplication Table Generator ===
1. Standard 10x10 table
2. Custom size table
3. Specific number table
4. Range of tables
Enter your choice (1-4): 1

=== Standard 10x10 Multiplication Table ===
    1  2  3  4  5  6  7  8  9 10 
   --- --- --- --- --- --- --- --- --- ---
 1 | 1  2  3  4  5  6  7  8  9 10 
 2 | 2  4  6  8 10 12 14 16 18 20 
 3 | 3  6  9 12 15 18 21 24 27 30 
 4 | 4  8 12 16 20 24 28 32 36 40 
 5 | 5 10 15 20 25 30 35 40 45 50 
 6 | 6 12 18 24 30 36 42 48 54 60 
 7 | 7 14 21 28 35 42 49 56 63 70 
 8 | 8 16 24 32 40 48 56 64 72 80 
 9 | 9 18 27 36 45 54 63 72 81 90 
10 |10 20 30 40 50 60 70 80 90 100 

Table generation complete!

Complexity Analysis:
- Time Complexity: O(n²) for nested loops
- Space Complexity: O(1) - no additional storage needed
- Table Formatting: Proper alignment and spacing
*/ 
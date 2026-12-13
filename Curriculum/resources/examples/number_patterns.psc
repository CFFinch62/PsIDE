PROGRAM NumberPatterns
    // Display various number patterns using loops
    // Demonstrates: For loops, Nested loops, Pattern generation
    
    DECLARE rows : INTEGER
    DECLARE i, j : INTEGER
    
    OUTPUT "=== Number Patterns ==="
    OUTPUT "Enter number of rows (1-10): "
    INPUT rows
    
    IF rows < 1 OR rows > 10 THEN
        OUTPUT "Invalid input! Using default of 5 rows."
        rows ← 5
    END IF
    
    // Pattern 1: Right triangle of numbers
    OUTPUT ""
    OUTPUT "Pattern 1: Right Triangle"
    FOR i ← 1 TO rows
        FOR j ← 1 TO i
            OUTPUT j + " "
        NEXT j
        OUTPUT ""  // New line
    NEXT i
    
    // Pattern 2: Inverted right triangle
    OUTPUT ""
    OUTPUT "Pattern 2: Inverted Right Triangle"
    FOR i ← rows TO 1 STEP -1
        FOR j ← 1 TO i
            OUTPUT j + " "
        NEXT j
        OUTPUT ""
    NEXT i
    
    // Pattern 3: Number pyramid
    OUTPUT ""
    OUTPUT "Pattern 3: Number Pyramid"
    FOR i ← 1 TO rows
        // Print spaces for alignment
        FOR j ← 1 TO (rows - i)
            OUTPUT "  "
        NEXT j
        // Print numbers
        FOR j ← 1 TO i
            OUTPUT j + " "
        NEXT j
        // Print numbers in reverse (excluding the last one)
        FOR j ← (i - 1) TO 1 STEP -1
            OUTPUT j + " "
        NEXT j
        OUTPUT ""
    NEXT i
    
    // Pattern 4: Multiplication table
    OUTPUT ""
    OUTPUT "Pattern 4: Multiplication Table"
    OUTPUT "   "  // Header spacing
    FOR j ← 1 TO 10
        OUTPUT j + "  "
    NEXT j
    OUTPUT ""
    
    FOR i ← 1 TO 10
        OUTPUT i + "  "  // Row header
        FOR j ← 1 TO 10
            IF (i * j) < 10 THEN
                OUTPUT " " + (i * j) + " "
            ELSE
                OUTPUT (i * j) + " "
            END IF
        NEXT j
        OUTPUT ""
    NEXT i
    
    // Pattern 5: Fibonacci triangle
    OUTPUT ""
    OUTPUT "Pattern 5: Fibonacci Triangle"
    DECLARE a, b, c : INTEGER
    
    FOR i ← 1 TO rows
        a ← 0
        b ← 1
        FOR j ← 1 TO i
            OUTPUT b + " "
            c ← a + b
            a ← b
            b ← c
        NEXT j
        OUTPUT ""
    NEXT i
    
    OUTPUT ""
    OUTPUT "Pattern demonstration complete!"
END PROGRAM

/*
Expected Output:
=== Number Patterns ===
Enter number of rows (1-10): 5

Pattern 1: Right Triangle
1 
1 2 
1 2 3 
1 2 3 4 
1 2 3 4 5 

Pattern 2: Inverted Right Triangle
1 2 3 4 5 
1 2 3 4 
1 2 3 
1 2 
1 

Pattern 3: Number Pyramid
    1 
  1 2 1 
1 2 3 2 1 

Pattern 4: Multiplication Table
   1  2  3  4  5  6  7  8  9 10 
1  1  2  3  4  5  6  7  8  9 10 
2  2  4  6  8 10 12 14 16 18 20 
3  3  6  9 12 15 18 21 24 27 30 
4  4  8 12 16 20 24 28 32 36 40 
5  5 10 15 20 25 30 35 40 45 50 
6  6 12 18 24 30 36 42 48 54 60 
7  7 14 21 28 35 42 49 56 63 70 
8  8 16 24 32 40 48 56 64 72 80 
9  9 18 27 36 45 54 63 72 81 90 
10 10 20 30 40 50 60 70 80 90 100 

Pattern 5: Fibonacci Triangle
1 
1 1 
1 1 2 
1 1 2 3 
1 1 2 3 5 

Pattern demonstration complete!

Complexity Analysis:
- Time Complexity: O(n²) for nested loops
- Space Complexity: O(1) - constant memory usage
- Pattern Generation: Demonstrates various mathematical patterns
*/ 
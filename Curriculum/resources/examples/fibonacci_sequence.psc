PROGRAM FibonacciSequence
    // Generate and analyze Fibonacci sequences
    // Demonstrates: Mathematical sequences, Loops, Array operations
    
    DECLARE choice : INTEGER
    DECLARE n : INTEGER
    
    OUTPUT "=== Fibonacci Sequence Generator ==="
    OUTPUT "1. Generate sequence to n terms"
    OUTPUT "2. Generate sequence up to limit"
    OUTPUT "3. Find specific Fibonacci number"
    OUTPUT "4. Analyze sequence properties"
    OUTPUT "Enter your choice (1-4): "
    INPUT choice
    
    CASE OF choice
        1 : CALL GenerateToNTerms()
        2 : CALL GenerateToLimit()
        3 : CALL FindSpecificNumber()
        4 : CALL AnalyzeSequence()
        OTHERWISE : OUTPUT "Invalid choice! Using option 1."
                   CALL GenerateToNTerms()
    END CASE
    
    OUTPUT "Fibonacci analysis complete!"
END PROGRAM

PROCEDURE GenerateToNTerms()
    // Generate Fibonacci sequence to n terms
    DECLARE n : INTEGER
    DECLARE fib : ARRAY[1:50] OF INTEGER
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "Enter number of terms (1-50): "
    INPUT n
    
    IF n < 1 OR n > 50 THEN
        OUTPUT "Invalid input! Using 20 terms."
        n ← 20
    END IF
    
    // Generate sequence
    fib[1] ← 0
    IF n > 1 THEN
        fib[2] ← 1
    END IF
    
    FOR i ← 3 TO n
        fib[i] ← fib[i-1] + fib[i-2]
    NEXT i
    
    // Display sequence
    OUTPUT "Fibonacci sequence (first " + n + " terms):"
    FOR i ← 1 TO n
        OUTPUT fib[i] + " "
        IF i MOD 10 = 0 THEN
            OUTPUT ""  // New line every 10 numbers
        END IF
    NEXT i
    OUTPUT ""
END PROCEDURE

PROCEDURE GenerateToLimit()
    // Generate Fibonacci sequence up to a limit
    DECLARE limit : INTEGER
    DECLARE fib : ARRAY[1:50] OF INTEGER
    DECLARE i, count : INTEGER
    
    OUTPUT ""
    OUTPUT "Enter upper limit: "
    INPUT limit
    
    IF limit < 0 THEN
        OUTPUT "Invalid limit! Using 1000."
        limit ← 1000
    END IF
    
    // Generate sequence up to limit
    fib[1] ← 0
    fib[2] ← 1
    count ← 2
    
    i ← 3
    WHILE fib[i-1] + fib[i-2] <= limit
        fib[i] ← fib[i-1] + fib[i-2]
        count ← count + 1
        i ← i + 1
    END WHILE
    
    // Display sequence
    OUTPUT "Fibonacci sequence up to " + limit + ":"
    FOR i ← 1 TO count
        OUTPUT fib[i] + " "
        IF i MOD 10 = 0 THEN
            OUTPUT ""
        END IF
    NEXT i
    OUTPUT ""
    OUTPUT "Total terms: " + count
END PROCEDURE

PROCEDURE FindSpecificNumber()
    // Find the nth Fibonacci number
    DECLARE n : INTEGER
    DECLARE result : INTEGER
    
    OUTPUT ""
    OUTPUT "Enter position (1-40): "
    INPUT n
    
    IF n < 1 OR n > 40 THEN
        OUTPUT "Invalid position! Using 20."
        n ← 20
    END IF
    
    result ← FIBONACCI_NUMBER(n)
    OUTPUT "Fibonacci number at position " + n + " is: " + result
END PROCEDURE

FUNCTION FIBONACCI_NUMBER(pos : INTEGER) RETURNS INTEGER
    // Calculate Fibonacci number at given position
    DECLARE a, b, c : INTEGER
    DECLARE i : INTEGER
    
    IF pos = 1 THEN
        RETURN 0
    ELSE IF pos = 2 THEN
        RETURN 1
    ELSE
        a ← 0
        b ← 1
        FOR i ← 3 TO pos
            c ← a + b
            a ← b
            b ← c
        NEXT i
        RETURN b
    END IF
END FUNCTION

PROCEDURE AnalyzeSequence()
    // Analyze properties of Fibonacci sequence
    DECLARE fib : ARRAY[1:30] OF INTEGER
    DECLARE i : INTEGER
    DECLARE evenCount, oddCount : INTEGER
    DECLARE sum : INTEGER
    
    // Generate first 30 Fibonacci numbers
    fib[1] ← 0
    fib[2] ← 1
    
    FOR i ← 3 TO 30
        fib[i] ← fib[i-1] + fib[i-2]
    NEXT i
    
    // Analyze properties
    evenCount ← 0
    oddCount ← 0
    sum ← 0
    
    FOR i ← 1 TO 30
        sum ← sum + fib[i]
        IF fib[i] MOD 2 = 0 THEN
            evenCount ← evenCount + 1
        ELSE
            oddCount ← oddCount + 1
        END IF
    NEXT i
    
    // Display analysis
    OUTPUT ""
    OUTPUT "=== Fibonacci Sequence Analysis (first 30 terms) ==="
    OUTPUT "Sequence:"
    FOR i ← 1 TO 30
        OUTPUT fib[i] + " "
        IF i MOD 10 = 0 THEN
            OUTPUT ""
        END IF
    NEXT i
    OUTPUT ""
    OUTPUT "Analysis:"
    OUTPUT "Total terms: 30"
    OUTPUT "Sum of all terms: " + sum
    OUTPUT "Even numbers: " + evenCount
    OUTPUT "Odd numbers: " + oddCount
    OUTPUT "Average: " + ROUND(sum / 30, 2)
    
    // Find largest and smallest
    DECLARE min, max : INTEGER
    min ← fib[1]
    max ← fib[1]
    
    FOR i ← 2 TO 30
        IF fib[i] < min THEN
            min ← fib[i]
        END IF
        IF fib[i] > max THEN
            max ← fib[i]
        END IF
    NEXT i
    
    OUTPUT "Smallest: " + min
    OUTPUT "Largest: " + max
    OUTPUT "Range: " + (max - min)
    
    // Check for perfect squares
    DECLARE perfectSquares : INTEGER
    perfectSquares ← 0
    OUTPUT "Perfect squares in sequence: "
    FOR i ← 1 TO 30
        IF IS_PERFECT_SQUARE(fib[i]) THEN
            OUTPUT fib[i] + " "
            perfectSquares ← perfectSquares + 1
        END IF
    NEXT i
    IF perfectSquares = 0 THEN
        OUTPUT "None found"
    END IF
    OUTPUT ""
END PROCEDURE

FUNCTION IS_PERFECT_SQUARE(num : INTEGER) RETURNS BOOLEAN
    // Check if a number is a perfect square
    DECLARE root : INTEGER
    
    IF num < 0 THEN
        RETURN FALSE
    END IF
    
    root ← 0
    WHILE root * root <= num
        IF root * root = num THEN
            RETURN TRUE
        END IF
        root ← root + 1
    END WHILE
    
    RETURN FALSE
END FUNCTION

/*
Expected Output:
=== Fibonacci Sequence Generator ===
1. Generate sequence to n terms
2. Generate sequence up to limit
3. Find specific Fibonacci number
4. Analyze sequence properties
Enter your choice (1-4): 1

Enter number of terms (1-50): 15
Fibonacci sequence (first 15 terms):
0 1 1 2 3 5 8 13 21 34 
55 89 144 233 377 

Fibonacci analysis complete!

Complexity Analysis:
- Time Complexity: O(n) for sequence generation
- Space Complexity: O(n) - stores sequence in array
- Mathematical Properties: Demonstrates sequence analysis
*/ 
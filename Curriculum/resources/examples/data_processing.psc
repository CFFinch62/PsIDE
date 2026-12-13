PROGRAM DataProcessing
    // Process a list of numbers with various operations
    // Demonstrates: While loops, Data validation, Statistical calculations
    
    DECLARE numbers : ARRAY[1:100] OF REAL
    DECLARE count : INTEGER
    DECLARE input : REAL
    DECLARE sum : REAL
    DECLARE average : REAL
    DECLARE min, max : REAL
    DECLARE i : INTEGER
    DECLARE validInput : BOOLEAN
    
    count ← 0
    sum ← 0
    
    OUTPUT "=== Data Processing ==="
    OUTPUT "Enter numbers (enter -999 to finish):"
    
    // Collect data
    WHILE count < 100
        OUTPUT "Enter number " + (count + 1) + ": "
        INPUT input
        
        IF input = -999 THEN
            BREAK
        END IF
        
        // Validate input (basic validation)
        validInput ← TRUE
        IF input < -1000 OR input > 1000 THEN
            OUTPUT "Number out of range (-1000 to 1000). Skipping..."
            validInput ← FALSE
        END IF
        
        IF validInput THEN
            count ← count + 1
            numbers[count] ← input
            sum ← sum + input
        END IF
    END WHILE
    
    // Process and display results
    IF count > 0 THEN
        average ← sum / count
        min ← numbers[1]
        max ← numbers[1]
        
        // Find min and max
        FOR i ← 2 TO count
            IF numbers[i] < min THEN
                min ← numbers[i]
            END IF
            IF numbers[i] > max THEN
                max ← numbers[i]
            END IF
        NEXT i
        
        // Display statistics
        OUTPUT ""
        OUTPUT "=== Data Analysis ==="
        OUTPUT "Total numbers entered: " + count
        OUTPUT "Sum: " + sum
        OUTPUT "Average: " + ROUND(average, 2)
        OUTPUT "Minimum: " + min
        OUTPUT "Maximum: " + max
        OUTPUT "Range: " + (max - min)
        
        // Display all numbers
        OUTPUT ""
        OUTPUT "All numbers entered:"
        FOR i ← 1 TO count
            OUTPUT numbers[i] + " "
            IF i MOD 10 = 0 THEN
                OUTPUT ""  // New line every 10 numbers
            END IF
        NEXT i
        OUTPUT ""
        
        // Count positive, negative, and zero
        DECLARE positive, negative, zero : INTEGER
        positive ← 0
        negative ← 0
        zero ← 0
        
        FOR i ← 1 TO count
            IF numbers[i] > 0 THEN
                positive ← positive + 1
            ELSE IF numbers[i] < 0 THEN
                negative ← negative + 1
            ELSE
                zero ← zero + 1
            END IF
        NEXT i
        
        OUTPUT ""
        OUTPUT "Number breakdown:"
        OUTPUT "Positive numbers: " + positive
        OUTPUT "Negative numbers: " + negative
        OUTPUT "Zero values: " + zero
        
        // Calculate standard deviation
        DECLARE variance : REAL
        DECLARE stdDev : REAL
        
        variance ← 0
        FOR i ← 1 TO count
            variance ← variance + (numbers[i] - average)²
        NEXT i
        variance ← variance / count
        stdDev ← √variance
        
        OUTPUT "Standard deviation: " + ROUND(stdDev, 2)
        
    ELSE
        OUTPUT "No valid numbers entered."
    END IF
    
    OUTPUT ""
    OUTPUT "Data processing complete!"
END PROGRAM

/*
Expected Output:
=== Data Processing ===
Enter numbers (enter -999 to finish):
Enter number 1: 10
Enter number 2: 25
Enter number 3: -5
Enter number 3: 0
Enter number 4: 42
Enter number 5: -999

=== Data Analysis ===
Total numbers entered: 4
Sum: 72
Average: 18.00
Minimum: -5
Maximum: 42
Range: 47

All numbers entered:
10 25 -5 0 

Number breakdown:
Positive numbers: 2
Negative numbers: 1
Zero values: 1
Standard deviation: 18.50

Data processing complete!

Complexity Analysis:
- Time Complexity: O(n) where n is number of inputs
- Space Complexity: O(n) - stores all numbers in array
- Data Validation: Range checking and input validation
*/ 
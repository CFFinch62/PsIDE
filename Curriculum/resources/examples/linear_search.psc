PROGRAM LinearSearch
    // Linear search algorithm to find a value in an array
    // Demonstrates: Arrays, Loops, Functions, Return values
    
    DECLARE numbers : ARRAY[1:10] OF INTEGER
    DECLARE searchValue : INTEGER
    DECLARE found : BOOLEAN
    DECLARE position : INTEGER
    DECLARE index : INTEGER
    
    // Initialize array with sample data
    numbers[1] ← 23
    numbers[2] ← 45
    numbers[3] ← 12
    numbers[4] ← 67
    numbers[5] ← 89
    numbers[6] ← 34
    numbers[7] ← 56
    numbers[8] ← 78
    numbers[9] ← 90
    numbers[10] ← 11
    
    // Get search value from user
    OUTPUT "Enter a number to search for: "
    INPUT searchValue
    
    // Call linear search function
    position ← LINEAR_SEARCH(numbers, searchValue)
    
    // Display result
    IF position > 0 THEN
        OUTPUT "Value " + searchValue + " found at position " + position
    ELSE
        OUTPUT "Value " + searchValue + " not found in array"
    END IF
    
    // Display array contents
    OUTPUT "Array contents: "
    FOR index ← 1 TO 10
        OUTPUT numbers[index] + " "
    NEXT index
END PROGRAM

FUNCTION LINEAR_SEARCH(arr : ARRAY[1:10] OF INTEGER, target : INTEGER) RETURNS INTEGER
    // Linear search function
    // Returns position of target if found, 0 if not found
    
    DECLARE i : INTEGER
    
    FOR i ← 1 TO 10
        IF arr[i] = target THEN
            RETURN i  // Found target, return position
        END IF
    NEXT i
    
    RETURN 0  // Target not found
END FUNCTION

/*
Expected Output:
Enter a number to search for: 67
Value 67 found at position 4
Array contents: 23 45 12 67 89 34 56 78 90 11

Enter a number to search for: 100
Value 100 not found in array
Array contents: 23 45 12 67 89 34 56 78 90 11

Complexity Analysis:
- Time Complexity: O(n) - worst case scans entire array
- Space Complexity: O(1) - constant extra space
- Best Case: O(1) - target found at first position
- Average Case: O(n/2) - target found in middle on average
*/ 
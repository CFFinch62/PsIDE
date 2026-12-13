PROGRAM ArrayUtilities
    // Array utility functions and operations
    // Demonstrates: Array manipulation, Helper functions, Common operations
    
    DECLARE choice : INTEGER
    
    OUTPUT "=== Array Utilities ==="
    OUTPUT "1. Array creation and initialization"
    OUTPUT "2. Array searching and filtering"
    OUTPUT "3. Array sorting and manipulation"
    OUTPUT "4. Array statistics and analysis"
    OUTPUT "5. Multi-dimensional arrays"
    OUTPUT "Enter your choice (1-5): "
    INPUT choice
    
    CASE OF choice
        1 : CALL ArrayCreation()
        2 : CALL ArraySearching()
        3 : CALL ArraySorting()
        4 : CALL ArrayStatistics()
        5 : CALL MultiDimensionalArrays()
        OTHERWISE : OUTPUT "Invalid choice! Using array creation."
                   CALL ArrayCreation()
    END CASE
    
    OUTPUT "Array utilities demonstration complete!"
END PROGRAM

PROCEDURE ArrayCreation()
    // Demonstrate array creation and initialization
    DECLARE numbers : ARRAY[1:10] OF INTEGER
    DECLARE names : ARRAY[1:5] OF STRING
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Array Creation and Initialization ==="
    
    // Initialize with sequential numbers
    CALL INITIALIZE_SEQUENTIAL(numbers, 10)
    OUTPUT "Sequential array:"
    CALL DISPLAY_ARRAY(numbers, 10)
    
    // Initialize with random numbers
    CALL INITIALIZE_RANDOM(numbers, 10, 1, 100)
    OUTPUT "Random array:"
    CALL DISPLAY_ARRAY(numbers, 10)
    
    // Initialize with specific values
    CALL INITIALIZE_WITH_VALUE(numbers, 10, 42)
    OUTPUT "Array filled with 42:"
    CALL DISPLAY_ARRAY(numbers, 10)
    
    // Initialize string array
    names[1] ← "Alice"
    names[2] ← "Bob"
    names[3] ← "Charlie"
    names[4] ← "Diana"
    names[5] ← "Eve"
    
    OUTPUT "String array:"
    CALL DISPLAY_STRING_ARRAY(names, 5)
    
    // Copy array
    DECLARE copy : ARRAY[1:10] OF INTEGER
    CALL COPY_ARRAY(numbers, copy, 10)
    OUTPUT "Copied array:"
    CALL DISPLAY_ARRAY(copy, 10)
    
    // Reverse array
    CALL REVERSE_ARRAY(numbers, 10)
    OUTPUT "Reversed array:"
    CALL DISPLAY_ARRAY(numbers, 10)
END PROCEDURE

PROCEDURE INITIALIZE_SEQUENTIAL(arr : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Initialize array with sequential numbers
    DECLARE i : INTEGER
    
    FOR i ← 1 TO size
        arr[i] ← i
    NEXT i
END PROCEDURE

PROCEDURE INITIALIZE_RANDOM(arr : ARRAY[1:10] OF INTEGER, size : INTEGER, min : INTEGER, max : INTEGER)
    // Initialize array with random numbers
    DECLARE i : INTEGER
    
    FOR i ← 1 TO size
        arr[i] ← RANDOM(min, max)
    NEXT i
END PROCEDURE

PROCEDURE INITIALIZE_WITH_VALUE(arr : ARRAY[1:10] OF INTEGER, size : INTEGER, value : INTEGER)
    // Initialize array with specific value
    DECLARE i : INTEGER
    
    FOR i ← 1 TO size
        arr[i] ← value
    NEXT i
END PROCEDURE

PROCEDURE DISPLAY_ARRAY(arr : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Display array contents
    DECLARE i : INTEGER
    
    FOR i ← 1 TO size
        OUTPUT arr[i] + " "
    NEXT i
    OUTPUT ""
END PROCEDURE

PROCEDURE DISPLAY_STRING_ARRAY(arr : ARRAY[1:5] OF STRING, size : INTEGER)
    // Display string array contents
    DECLARE i : INTEGER
    
    FOR i ← 1 TO size
        OUTPUT arr[i] + " "
    NEXT i
    OUTPUT ""
END PROCEDURE

PROCEDURE COPY_ARRAY(source : ARRAY[1:10] OF INTEGER, destination : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Copy one array to another
    DECLARE i : INTEGER
    
    FOR i ← 1 TO size
        destination[i] ← source[i]
    NEXT i
END PROCEDURE

PROCEDURE REVERSE_ARRAY(arr : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Reverse array in place
    DECLARE i : INTEGER
    DECLARE temp : INTEGER
    
    FOR i ← 1 TO size/2
        temp ← arr[i]
        arr[i] ← arr[size - i + 1]
        arr[size - i + 1] ← temp
    NEXT i
END PROCEDURE

PROCEDURE ArraySearching()
    // Demonstrate array searching and filtering
    DECLARE numbers : ARRAY[1:10] OF INTEGER
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Array Searching and Filtering ==="
    
    // Initialize array
    CALL INITIALIZE_RANDOM(numbers, 10, 1, 50)
    OUTPUT "Original array:"
    CALL DISPLAY_ARRAY(numbers, 10)
    
    // Linear search
    DECLARE searchValue : INTEGER
    DECLARE position : INTEGER
    
    searchValue ← 25
    position ← LINEAR_SEARCH(numbers, 10, searchValue)
    
    IF position > 0 THEN
        OUTPUT "Value " + searchValue + " found at position " + position
    ELSE
        OUTPUT "Value " + searchValue + " not found"
    END IF
    
    // Find maximum and minimum
    DECLARE max, min : INTEGER
    max ← FIND_MAXIMUM(numbers, 10)
    min ← FIND_MINIMUM(numbers, 10)
    
    OUTPUT "Maximum value: " + max
    OUTPUT "Minimum value: " + min
    
    // Count occurrences
    DECLARE target : INTEGER
    target ← 15
    DECLARE count : INTEGER
    count ← COUNT_OCCURRENCES(numbers, 10, target)
    OUTPUT "Occurrences of " + target + ": " + count
    
    // Filter even numbers
    DECLARE evens : ARRAY[1:10] OF INTEGER
    DECLARE evenCount : INTEGER
    evenCount ← FILTER_EVEN_NUMBERS(numbers, evens, 10)
    
    OUTPUT "Even numbers (" + evenCount + "):"
    CALL DISPLAY_ARRAY(evens, evenCount)
    
    // Filter numbers greater than average
    DECLARE aboveAvg : ARRAY[1:10] OF INTEGER
    DECLARE aboveCount : INTEGER
    aboveCount ← FILTER_ABOVE_AVERAGE(numbers, aboveAvg, 10)
    
    OUTPUT "Numbers above average (" + aboveCount + "):"
    CALL DISPLAY_ARRAY(aboveAvg, aboveCount)
END PROCEDURE

FUNCTION LINEAR_SEARCH(arr : ARRAY[1:10] OF INTEGER, size : INTEGER, target : INTEGER) RETURNS INTEGER
    // Linear search for target value
    DECLARE i : INTEGER
    
    FOR i ← 1 TO size
        IF arr[i] = target THEN
            RETURN i
        END IF
    NEXT i
    
    RETURN 0  // Not found
END FUNCTION

FUNCTION FIND_MAXIMUM(arr : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS INTEGER
    // Find maximum value in array
    DECLARE max : INTEGER
    DECLARE i : INTEGER
    
    max ← arr[1]
    
    FOR i ← 2 TO size
        IF arr[i] > max THEN
            max ← arr[i]
        END IF
    NEXT i
    
    RETURN max
END FUNCTION

FUNCTION FIND_MINIMUM(arr : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS INTEGER
    // Find minimum value in array
    DECLARE min : INTEGER
    DECLARE i : INTEGER
    
    min ← arr[1]
    
    FOR i ← 2 TO size
        IF arr[i] < min THEN
            min ← arr[i]
        END IF
    NEXT i
    
    RETURN min
END FUNCTION

FUNCTION COUNT_OCCURRENCES(arr : ARRAY[1:10] OF INTEGER, size : INTEGER, target : INTEGER) RETURNS INTEGER
    // Count occurrences of target value
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    
    count ← 0
    
    FOR i ← 1 TO size
        IF arr[i] = target THEN
            count ← count + 1
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

FUNCTION FILTER_EVEN_NUMBERS(source : ARRAY[1:10] OF INTEGER, destination : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS INTEGER
    // Filter even numbers from source to destination
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    
    count ← 0
    
    FOR i ← 1 TO size
        IF source[i] MOD 2 = 0 THEN
            count ← count + 1
            destination[count] ← source[i]
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

FUNCTION FILTER_ABOVE_AVERAGE(source : ARRAY[1:10] OF INTEGER, destination : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS INTEGER
    // Filter numbers above average
    DECLARE average : REAL
    DECLARE sum : INTEGER
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    
    // Calculate average
    sum ← 0
    FOR i ← 1 TO size
        sum ← sum + source[i]
    NEXT i
    average ← sum / size
    
    // Filter above average
    count ← 0
    FOR i ← 1 TO size
        IF source[i] > average THEN
            count ← count + 1
            destination[count] ← source[i]
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

PROCEDURE ArraySorting()
    // Demonstrate array sorting and manipulation
    DECLARE numbers : ARRAY[1:10] OF INTEGER
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Array Sorting and Manipulation ==="
    
    // Initialize array
    CALL INITIALIZE_RANDOM(numbers, 10, 1, 100)
    OUTPUT "Original array:"
    CALL DISPLAY_ARRAY(numbers, 10)
    
    // Bubble sort
    DECLARE sorted : ARRAY[1:10] OF INTEGER
    CALL COPY_ARRAY(numbers, sorted, 10)
    CALL BUBBLE_SORT(sorted, 10)
    
    OUTPUT "Bubble sorted array:"
    CALL DISPLAY_ARRAY(sorted, 10)
    
    // Selection sort
    CALL COPY_ARRAY(numbers, sorted, 10)
    CALL SELECTION_SORT(sorted, 10)
    
    OUTPUT "Selection sorted array:"
    CALL DISPLAY_ARRAY(sorted, 10)
    
    // Insertion sort
    CALL COPY_ARRAY(numbers, sorted, 10)
    CALL INSERTION_SORT(sorted, 10)
    
    OUTPUT "Insertion sorted array:"
    CALL DISPLAY_ARRAY(sorted, 10)
    
    // Remove duplicates
    DECLARE unique : ARRAY[1:10] OF INTEGER
    DECLARE uniqueCount : INTEGER
    uniqueCount ← REMOVE_DUPLICATES(sorted, unique, 10)
    
    OUTPUT "Array with duplicates removed (" + uniqueCount + " elements):"
    CALL DISPLAY_ARRAY(unique, uniqueCount)
    
    // Rotate array
    CALL COPY_ARRAY(numbers, sorted, 10)
    CALL ROTATE_ARRAY(sorted, 10, 3)
    
    OUTPUT "Array rotated by 3 positions:"
    CALL DISPLAY_ARRAY(sorted, 10)
END PROCEDURE

PROCEDURE BUBBLE_SORT(arr : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Bubble sort algorithm
    DECLARE i, j : INTEGER
    DECLARE temp : INTEGER
    
    FOR i ← 1 TO size - 1
        FOR j ← 1 TO size - i
            IF arr[j] > arr[j + 1] THEN
                temp ← arr[j]
                arr[j] ← arr[j + 1]
                arr[j + 1] ← temp
            END IF
        NEXT j
    NEXT i
END PROCEDURE

PROCEDURE SELECTION_SORT(arr : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Selection sort algorithm
    DECLARE i, j : INTEGER
    DECLARE minIndex, temp : INTEGER
    
    FOR i ← 1 TO size - 1
        minIndex ← i
        FOR j ← i + 1 TO size
            IF arr[j] < arr[minIndex] THEN
                minIndex ← j
            END IF
        NEXT j
        
        temp ← arr[i]
        arr[i] ← arr[minIndex]
        arr[minIndex] ← temp
    NEXT i
END PROCEDURE

PROCEDURE INSERTION_SORT(arr : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Insertion sort algorithm
    DECLARE i, j : INTEGER
    DECLARE key : INTEGER
    
    FOR i ← 2 TO size
        key ← arr[i]
        j ← i - 1
        
        WHILE j > 0 AND arr[j] > key
            arr[j + 1] ← arr[j]
            j ← j - 1
        END WHILE
        
        arr[j + 1] ← key
    NEXT i
END PROCEDURE

FUNCTION REMOVE_DUPLICATES(source : ARRAY[1:10] OF INTEGER, destination : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS INTEGER
    // Remove duplicate elements from sorted array
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    
    IF size = 0 THEN
        RETURN 0
    END IF
    
    count ← 1
    destination[1] ← source[1]
    
    FOR i ← 2 TO size
        IF source[i] ≠ source[i - 1] THEN
            count ← count + 1
            destination[count] ← source[i]
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

PROCEDURE ROTATE_ARRAY(arr : ARRAY[1:10] OF INTEGER, size : INTEGER, positions : INTEGER)
    // Rotate array by specified number of positions
    DECLARE temp : ARRAY[1:10] OF INTEGER
    DECLARE i : INTEGER
    
    // Normalize positions
    positions ← positions MOD size
    IF positions < 0 THEN
        positions ← positions + size
    END IF
    
    // Copy to temp array
    FOR i ← 1 TO size
        temp[i] ← arr[i]
    NEXT i
    
    // Rotate
    FOR i ← 1 TO size
        arr[i] ← temp[((i - 1 - positions + size) MOD size) + 1]
    NEXT i
END PROCEDURE

PROCEDURE ArrayStatistics()
    // Demonstrate array statistics and analysis
    DECLARE numbers : ARRAY[1:10] OF INTEGER
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Array Statistics and Analysis ==="
    
    // Initialize array
    CALL INITIALIZE_RANDOM(numbers, 10, 1, 100)
    OUTPUT "Array:"
    CALL DISPLAY_ARRAY(numbers, 10)
    
    // Basic statistics
    DECLARE sum, average : REAL
    DECLARE max, min : INTEGER
    
    sum ← CALCULATE_SUM(numbers, 10)
    average ← CALCULATE_AVERAGE(numbers, 10)
    max ← FIND_MAXIMUM(numbers, 10)
    min ← FIND_MINIMUM(numbers, 10)
    
    OUTPUT "Sum: " + sum
    OUTPUT "Average: " + ROUND(average, 2)
    OUTPUT "Maximum: " + max
    OUTPUT "Minimum: " + min
    OUTPUT "Range: " + (max - min)
    
    // Variance and standard deviation
    DECLARE variance, stdDev : REAL
    variance ← CALCULATE_VARIANCE(numbers, 10)
    stdDev ← √variance
    
    OUTPUT "Variance: " + ROUND(variance, 4)
    OUTPUT "Standard Deviation: " + ROUND(stdDev, 4)
    
    // Median
    DECLARE sorted : ARRAY[1:10] OF INTEGER
    DECLARE median : REAL
    CALL COPY_ARRAY(numbers, sorted, 10)
    CALL BUBBLE_SORT(sorted, 10)
    median ← CALCULATE_MEDIAN(sorted, 10)
    
    OUTPUT "Median: " + ROUND(median, 2)
    
    // Mode
    DECLARE mode : INTEGER
    mode ← FIND_MODE(numbers, 10)
    OUTPUT "Mode: " + mode
    
    // Frequency analysis
    CALL ANALYZE_FREQUENCY(numbers, 10)
END PROCEDURE

FUNCTION CALCULATE_SUM(arr : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS REAL
    // Calculate sum of array elements
    DECLARE sum : REAL
    DECLARE i : INTEGER
    
    sum ← 0
    FOR i ← 1 TO size
        sum ← sum + arr[i]
    NEXT i
    
    RETURN sum
END FUNCTION

FUNCTION CALCULATE_AVERAGE(arr : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS REAL
    // Calculate average of array elements
    RETURN CALCULATE_SUM(arr, size) / size
END FUNCTION

FUNCTION CALCULATE_VARIANCE(arr : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS REAL
    // Calculate variance of array elements
    DECLARE mean : REAL
    DECLARE sumSquares : REAL
    DECLARE i : INTEGER
    
    mean ← CALCULATE_AVERAGE(arr, size)
    sumSquares ← 0
    
    FOR i ← 1 TO size
        sumSquares ← sumSquares + (arr[i] - mean)²
    NEXT i
    
    RETURN sumSquares / size
END FUNCTION

FUNCTION CALCULATE_MEDIAN(arr : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS REAL
    // Calculate median of sorted array
    IF size MOD 2 = 0 THEN
        RETURN (arr[size/2] + arr[size/2 + 1]) / 2
    ELSE
        RETURN arr[(size + 1)/2]
    END IF
END FUNCTION

FUNCTION FIND_MODE(arr : ARRAY[1:10] OF INTEGER, size : INTEGER) RETURNS INTEGER
    // Find mode (most frequent value) in array
    DECLARE frequency : ARRAY[1:101] OF INTEGER
    DECLARE i, maxFreq, mode : INTEGER
    
    // Initialize frequency array
    FOR i ← 1 TO 101
        frequency[i] ← 0
    NEXT i
    
    // Count frequencies
    FOR i ← 1 TO size
        frequency[arr[i]] ← frequency[arr[i]] + 1
    NEXT i
    
    // Find mode
    maxFreq ← 0
    mode ← arr[1]
    
    FOR i ← 1 TO 101
        IF frequency[i] > maxFreq THEN
            maxFreq ← frequency[i]
            mode ← i
        END IF
    NEXT i
    
    RETURN mode
END FUNCTION

PROCEDURE ANALYZE_FREQUENCY(arr : ARRAY[1:10] OF INTEGER, size : INTEGER)
    // Analyze frequency of values in array
    DECLARE frequency : ARRAY[1:101] OF INTEGER
    DECLARE i : INTEGER
    
    // Initialize frequency array
    FOR i ← 1 TO 101
        frequency[i] ← 0
    NEXT i
    
    // Count frequencies
    FOR i ← 1 TO size
        frequency[arr[i]] ← frequency[arr[i]] + 1
    NEXT i
    
    OUTPUT "Frequency Analysis:"
    FOR i ← 1 TO 101
        IF frequency[i] > 0 THEN
            OUTPUT "Value " + i + ": " + frequency[i] + " times"
        END IF
    NEXT i
END PROCEDURE

PROCEDURE MultiDimensionalArrays()
    // Demonstrate multi-dimensional arrays
    DECLARE matrix : ARRAY[1:3, 1:3] OF INTEGER
    DECLARE i, j : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Multi-Dimensional Arrays ==="
    
    // Initialize 2D array
    FOR i ← 1 TO 3
        FOR j ← 1 TO 3
            matrix[i, j] ← RANDOM(1, 9)
        NEXT j
    NEXT i
    
    OUTPUT "3x3 Matrix:"
    CALL DISPLAY_MATRIX(matrix, 3, 3)
    
    // Calculate row sums
    DECLARE rowSums : ARRAY[1:3] OF INTEGER
    FOR i ← 1 TO 3
        rowSums[i] ← CALCULATE_ROW_SUM(matrix, i, 3)
    NEXT i
    
    OUTPUT "Row sums:"
    CALL DISPLAY_ARRAY(rowSums, 3)
    
    // Calculate column sums
    DECLARE colSums : ARRAY[1:3] OF INTEGER
    FOR j ← 1 TO 3
        colSums[j] ← CALCULATE_COLUMN_SUM(matrix, j, 3)
    NEXT j
    
    OUTPUT "Column sums:"
    CALL DISPLAY_ARRAY(colSums, 3)
    
    // Transpose matrix
    DECLARE transpose : ARRAY[1:3, 1:3] OF INTEGER
    CALL TRANSPOSE_MATRIX(matrix, transpose, 3, 3)
    
    OUTPUT "Transposed matrix:"
    CALL DISPLAY_MATRIX(transpose, 3, 3)
    
    // Calculate diagonal sum
    DECLARE diagonalSum : INTEGER
    diagonalSum ← CALCULATE_DIAGONAL_SUM(matrix, 3)
    OUTPUT "Diagonal sum: " + diagonalSum
END PROCEDURE

PROCEDURE DISPLAY_MATRIX(matrix : ARRAY[1:3, 1:3] OF INTEGER, rows : INTEGER, cols : INTEGER)
    // Display 2D matrix
    DECLARE i, j : INTEGER
    
    FOR i ← 1 TO rows
        FOR j ← 1 TO cols
            OUTPUT matrix[i, j] + " "
        NEXT j
        OUTPUT ""
    NEXT i
END PROCEDURE

FUNCTION CALCULATE_ROW_SUM(matrix : ARRAY[1:3, 1:3] OF INTEGER, row : INTEGER, cols : INTEGER) RETURNS INTEGER
    // Calculate sum of a specific row
    DECLARE sum : INTEGER
    DECLARE j : INTEGER
    
    sum ← 0
    FOR j ← 1 TO cols
        sum ← sum + matrix[row, j]
    NEXT j
    
    RETURN sum
END FUNCTION

FUNCTION CALCULATE_COLUMN_SUM(matrix : ARRAY[1:3, 1:3] OF INTEGER, col : INTEGER, rows : INTEGER) RETURNS INTEGER
    // Calculate sum of a specific column
    DECLARE sum : INTEGER
    DECLARE i : INTEGER
    
    sum ← 0
    FOR i ← 1 TO rows
        sum ← sum + matrix[i, col]
    NEXT i
    
    RETURN sum
END FUNCTION

PROCEDURE TRANSPOSE_MATRIX(source : ARRAY[1:3, 1:3] OF INTEGER, destination : ARRAY[1:3, 1:3] OF INTEGER, rows : INTEGER, cols : INTEGER)
    // Transpose a matrix
    DECLARE i, j : INTEGER
    
    FOR i ← 1 TO rows
        FOR j ← 1 TO cols
            destination[j, i] ← source[i, j]
        NEXT j
    NEXT i
END PROCEDURE

FUNCTION CALCULATE_DIAGONAL_SUM(matrix : ARRAY[1:3, 1:3] OF INTEGER, size : INTEGER) RETURNS INTEGER
    // Calculate sum of main diagonal
    DECLARE sum : INTEGER
    DECLARE i : INTEGER
    
    sum ← 0
    FOR i ← 1 TO size
        sum ← sum + matrix[i, i]
    NEXT i
    
    RETURN sum
END FUNCTION

/*
Expected Output:
=== Array Utilities ===
1. Array creation and initialization
2. Array searching and filtering
3. Array sorting and manipulation
4. Array statistics and analysis
5. Multi-dimensional arrays
Enter your choice (1-5): 1

=== Array Creation and Initialization ===
Sequential array:
1 2 3 4 5 6 7 8 9 10 
Random array:
23 45 12 67 89 34 56 78 90 11 
Array filled with 42:
42 42 42 42 42 42 42 42 42 42 
String array:
Alice Bob Charlie Diana Eve 
Copied array:
42 42 42 42 42 42 42 42 42 42 
Reversed array:
42 42 42 42 42 42 42 42 42 42 

Array utilities demonstration complete!

Complexity Analysis:
- Time Complexity: Varies by operation (O(n) to O(n²))
- Space Complexity: O(n) - stores arrays in memory
- Array Operations: Comprehensive set of array manipulation functions
*/ 
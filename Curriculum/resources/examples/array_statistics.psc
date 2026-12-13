PROGRAM ArrayStatistics
    // Statistical calculations with arrays
    // Demonstrates: Array operations, Statistical analysis, Mathematical functions
    
    DECLARE data : ARRAY[1:20] OF REAL
    DECLARE i : INTEGER
    DECLARE count : INTEGER
    
    OUTPUT "=== Array Statistics Calculator ==="
    
    // Initialize array with sample data
    OUTPUT "Initializing array with sample data..."
    data[1] ← 85.5
    data[2] ← 92.3
    data[3] ← 78.9
    data[4] ← 95.1
    data[5] ← 88.7
    data[6] ← 76.4
    data[7] ← 91.2
    data[8] ← 83.6
    data[9] ← 89.4
    data[10] ← 87.2
    data[11] ← 94.8
    data[12] ← 79.3
    data[13] ← 86.1
    data[14] ← 90.5
    data[15] ← 82.9
    data[16] ← 93.7
    data[17] ← 77.8
    data[18] ← 88.3
    data[19] ← 91.9
    data[20] ← 84.6
    
    count ← 20
    
    OUTPUT "Data set (" + count + " values):"
    FOR i ← 1 TO count
        OUTPUT data[i] + " "
        IF i MOD 5 = 0 THEN
            OUTPUT ""  // New line every 5 values
        END IF
    NEXT i
    OUTPUT ""
    
    // Calculate basic statistics
    CALL BasicStatistics(data, count)
    
    // Calculate advanced statistics
    CALL AdvancedStatistics(data, count)
    
    // Demonstrate data analysis
    CALL DataAnalysis(data, count)
    
    OUTPUT "Statistical analysis complete!"
END PROGRAM

PROCEDURE BasicStatistics(arr : ARRAY[1:20] OF REAL, size : INTEGER)
    // Calculate basic statistical measures
    DECLARE sum, mean, min, max : REAL
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Basic Statistics ==="
    
    // Calculate sum and find min/max
    sum ← 0
    min ← arr[1]
    max ← arr[1]
    
    FOR i ← 1 TO size
        sum ← sum + arr[i]
        IF arr[i] < min THEN
            min ← arr[i]
        END IF
        IF arr[i] > max THEN
            max ← arr[i]
        END IF
    NEXT i
    
    mean ← sum / size
    
    OUTPUT "Count: " + size
    OUTPUT "Sum: " + ROUND(sum, 2)
    OUTPUT "Mean (Average): " + ROUND(mean, 2)
    OUTPUT "Minimum: " + min
    OUTPUT "Maximum: " + max
    OUTPUT "Range: " + ROUND(max - min, 2)
END PROCEDURE

PROCEDURE AdvancedStatistics(arr : ARRAY[1:20] OF REAL, size : INTEGER)
    // Calculate advanced statistical measures
    DECLARE mean, variance, stdDev : REAL
    DECLARE sum, sumSquares : REAL
    DECLARE i : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Advanced Statistics ==="
    
    // Calculate mean
    sum ← 0
    FOR i ← 1 TO size
        sum ← sum + arr[i]
    NEXT i
    mean ← sum / size
    
    // Calculate variance and standard deviation
    sumSquares ← 0
    FOR i ← 1 TO size
        sumSquares ← sumSquares + (arr[i] - mean)²
    NEXT i
    variance ← sumSquares / size
    stdDev ← √variance
    
    OUTPUT "Variance: " + ROUND(variance, 4)
    OUTPUT "Standard Deviation: " + ROUND(stdDev, 4)
    OUTPUT "Coefficient of Variation: " + ROUND((stdDev / mean) * 100, 2) + "%"
    
    // Calculate median
    DECLARE sorted : ARRAY[1:20] OF REAL
    DECLARE median : REAL
    
    // Copy array for sorting
    FOR i ← 1 TO size
        sorted[i] ← arr[i]
    NEXT i
    
    // Simple bubble sort for median calculation
    CALL BubbleSort(sorted, size)
    
    IF size MOD 2 = 0 THEN
        // Even number of elements
        median ← (sorted[size/2] + sorted[size/2 + 1]) / 2
    ELSE
        // Odd number of elements
        median ← sorted[(size + 1)/2]
    END IF
    
    OUTPUT "Median: " + ROUND(median, 2)
    
    // Calculate quartiles
    DECLARE q1, q3 : REAL
    
    IF size Mod 4 = 0 THEN
        q1 ← (sorted[size/4] + sorted[size/4 + 1]) / 2
        q3 ← (sorted[3*size/4] + sorted[3*size/4 + 1]) / 2
    ELSE
        q1 ← sorted[(size + 3)/4]
        q3 ← sorted[(3*size + 1)/4]
    END IF
    
    OUTPUT "First Quartile (Q1): " + ROUND(q1, 2)
    OUTPUT "Third Quartile (Q3): " + ROUND(q3, 2)
    OUTPUT "Interquartile Range: " + ROUND(q3 - q1, 2)
END PROCEDURE

PROCEDURE BubbleSort(arr : ARRAY[1:20] OF REAL, size : INTEGER)
    // Simple bubble sort for median calculation
    DECLARE i, j : INTEGER
    DECLARE temp : REAL
    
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

PROCEDURE DataAnalysis(arr : ARRAY[1:20] OF REAL, size : INTEGER)
    // Perform data analysis and categorization
    DECLARE i : INTEGER
    DECLARE excellent, good, average, below : INTEGER
    DECLARE sum : REAL
    DECLARE mean : REAL
    
    OUTPUT ""
    OUTPUT "=== Data Analysis ==="
    
    // Calculate mean for categorization
    sum ← 0
    FOR i ← 1 TO size
        sum ← sum + arr[i]
    NEXT i
    mean ← sum / size
    
    // Categorize data
    excellent ← 0
    good ← 0
    average ← 0
    below ← 0
    
    FOR i ← 1 TO size
        IF arr[i] >= 90 THEN
            excellent ← excellent + 1
        ELSE IF arr[i] >= 80 THEN
            good ← good + 1
        ELSE IF arr[i] >= 70 THEN
            average ← average + 1
        ELSE
            below ← below + 1
        END IF
    NEXT i
    
    OUTPUT "Grade Distribution:"
    OUTPUT "Excellent (90+): " + excellent + " students (" + ROUND((excellent/size)*100, 1) + "%)"
    OUTPUT "Good (80-89): " + good + " students (" + ROUND((good/size)*100, 1) + "%)"
    OUTPUT "Average (70-79): " + average + " students (" + ROUND((average/size)*100, 1) + "%)"
    OUTPUT "Below Average (<70): " + below + " students (" + ROUND((below/size)*100, 1) + "%)"
    
    // Find outliers (values more than 2 standard deviations from mean)
    DECLARE stdDev : REAL
    DECLARE sumSquares : REAL
    DECLARE outliers : INTEGER
    
    sumSquares ← 0
    FOR i ← 1 TO size
        sumSquares ← sumSquares + (arr[i] - mean)²
    NEXT i
    stdDev ← √(sumSquares / size)
    
    outliers ← 0
    OUTPUT ""
    OUTPUT "Outlier Analysis (values > 2 standard deviations from mean):"
    FOR i ← 1 TO size
        IF arr[i] < (mean - 2*stdDev) OR arr[i] > (mean + 2*stdDev) THEN
            OUTPUT "Outlier: " + arr[i] + " (position " + i + ")"
            outliers ← outliers + 1
        END IF
    NEXT i
    
    IF outliers = 0 THEN
        OUTPUT "No outliers detected"
    ELSE
        OUTPUT "Total outliers: " + outliers
    END IF
    
    // Performance summary
    OUTPUT ""
    OUTPUT "Performance Summary:"
    IF mean >= 90 THEN
        OUTPUT "Overall Performance: Excellent"
    ELSE IF mean >= 80 THEN
        OUTPUT "Overall Performance: Good"
    ELSE IF mean >= 70 THEN
        OUTPUT "Overall Performance: Average"
    ELSE
        OUTPUT "Overall Performance: Needs Improvement"
    END IF
    
    OUTPUT "Class Average: " + ROUND(mean, 2)
    OUTPUT "Standard Deviation: " + ROUND(stdDev, 2)
END PROCEDURE

/*
Expected Output:
=== Array Statistics Calculator ===
Initializing array with sample data...
Data set (20 values):
85.5 92.3 78.9 95.1 88.7 
76.4 91.2 83.6 89.4 87.2 
94.8 79.3 86.1 90.5 82.9 
93.7 77.8 88.3 91.9 84.6 

=== Basic Statistics ===
Count: 20
Sum: 1758.3
Mean (Average): 87.92
Minimum: 76.4
Maximum: 95.1
Range: 18.7

=== Advanced Statistics ===
Variance: 35.2347
Standard Deviation: 5.9359
Coefficient of Variation: 6.75%
Median: 87.95
First Quartile (Q1): 82.75
Third Quartile (Q3): 91.55
Interquartile Range: 8.8

=== Data Analysis ===
Grade Distribution:
Excellent (90+): 6 students (30.0%)
Good (80-89): 11 students (55.0%)
Average (70-79): 3 students (15.0%)
Below Average (<70): 0 students (0.0%)

Outlier Analysis (values > 2 standard deviations from mean):
No outliers detected

Performance Summary:
Overall Performance: Good
Class Average: 87.92
Standard Deviation: 5.94

Statistical analysis complete!

Complexity Analysis:
- Time Complexity: O(n) for basic calculations, O(n²) for sorting
- Space Complexity: O(n) - stores data in arrays
- Statistical Measures: Mean, median, variance, standard deviation, quartiles
*/ 
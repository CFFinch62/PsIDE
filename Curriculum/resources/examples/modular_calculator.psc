PROGRAM ModularCalculator
    // Modular calculator with separate modules for different operations
    // Demonstrates: Modular program design, Procedure organization, Code reusability
    
    DECLARE choice : INTEGER
    DECLARE continue : BOOLEAN
    
    continue ← TRUE
    
    WHILE continue
        CALL DisplayMainMenu()
        INPUT choice
        
        CASE OF choice
            1 : CALL BasicOperations()
            2 : CALL ScientificOperations()
            3 : CALL StatisticalOperations()
            4 : CALL FinancialOperations()
            5 : CALL UnitConversions()
            6 : continue ← FALSE
            OTHERWISE : OUTPUT "Invalid choice! Please enter 1-6."
        END CASE
        
        IF continue THEN
            OUTPUT ""
            OUTPUT "Press Enter to continue..."
            INPUT choice  // Dummy input to pause
        END IF
    END WHILE
    
    OUTPUT "Thank you for using Modular Calculator!"
END PROGRAM

PROCEDURE DisplayMainMenu()
    // Display the main menu
    OUTPUT ""
    OUTPUT "=== Modular Calculator ==="
    OUTPUT "1. Basic Operations"
    OUTPUT "2. Scientific Operations"
    OUTPUT "3. Statistical Operations"
    OUTPUT "4. Financial Operations"
    OUTPUT "5. Unit Conversions"
    OUTPUT "6. Exit"
    OUTPUT "Enter your choice (1-6): "
END PROCEDURE

PROCEDURE BasicOperations()
    // Handle basic arithmetic operations
    DECLARE subChoice : INTEGER
    DECLARE num1, num2 : REAL
    
    WHILE TRUE
        OUTPUT ""
        OUTPUT "=== Basic Operations ==="
        OUTPUT "1. Addition"
        OUTPUT "2. Subtraction"
        OUTPUT "3. Multiplication"
        OUTPUT "4. Division"
        OUTPUT "5. Modulo"
        OUTPUT "6. Power"
        OUTPUT "7. Back to main menu"
        OUTPUT "Enter your choice (1-7): "
        INPUT subChoice
        
        IF subChoice = 7 THEN
            BREAK
        END IF
        
        IF subChoice >= 1 AND subChoice <= 6 THEN
            OUTPUT "Enter first number: "
            INPUT num1
            OUTPUT "Enter second number: "
            INPUT num2
            
            CASE OF subChoice
                1 : CALL PerformAddition(num1, num2)
                2 : CALL PerformSubtraction(num1, num2)
                3 : CALL PerformMultiplication(num1, num2)
                4 : CALL PerformDivision(num1, num2)
                5 : CALL PerformModulo(num1, num2)
                6 : CALL PerformPower(num1, num2)
            END CASE
        ELSE
            OUTPUT "Invalid choice!"
        END IF
    END WHILE
END PROCEDURE

PROCEDURE PerformAddition(a : REAL, b : REAL)
    // Perform addition
    OUTPUT a + " + " + b + " = " + (a + b)
END PROCEDURE

PROCEDURE PerformSubtraction(a : REAL, b : REAL)
    // Perform subtraction
    OUTPUT a + " - " + b + " = " + (a - b)
END PROCEDURE

PROCEDURE PerformMultiplication(a : REAL, b : REAL)
    // Perform multiplication
    OUTPUT a + " × " + b + " = " + (a * b)
END PROCEDURE

PROCEDURE PerformDivision(a : REAL, b : REAL)
    // Perform division with error checking
    IF b = 0 THEN
        OUTPUT "Error: Division by zero!"
    ELSE
        OUTPUT a + " ÷ " + b + " = " + ROUND(a / b, 4)
    END IF
END PROCEDURE

PROCEDURE PerformModulo(a : REAL, b : REAL)
    // Perform modulo operation
    IF b = 0 THEN
        OUTPUT "Error: Modulo by zero!"
    ELSE
        OUTPUT a + " MOD " + b + " = " + (a - (b * INT(a / b)))
    END IF
END PROCEDURE

PROCEDURE PerformPower(a : REAL, b : REAL)
    // Perform power operation
    DECLARE result : REAL
    DECLARE i : INTEGER
    
    IF b = 0 THEN
        result ← 1
    ELSE IF b > 0 THEN
        result ← 1
        FOR i ← 1 TO INT(b)
            result ← result * a
        NEXT i
    ELSE
        result ← 1 / PerformPower(a, -b)
    END IF
    
    OUTPUT a + "^" + b + " = " + ROUND(result, 4)
END PROCEDURE

PROCEDURE ScientificOperations()
    // Handle scientific operations
    DECLARE subChoice : INTEGER
    DECLARE num : REAL
    
    WHILE TRUE
        OUTPUT ""
        OUTPUT "=== Scientific Operations ==="
        OUTPUT "1. Square root"
        OUTPUT "2. Cube root"
        OUTPUT "3. Factorial"
        OUTPUT "4. Absolute value"
        OUTPUT "5. Round to nearest integer"
        OUTPUT "6. Back to main menu"
        OUTPUT "Enter your choice (1-6): "
        INPUT subChoice
        
        IF subChoice = 6 THEN
            BREAK
        END IF
        
        IF subChoice >= 1 AND subChoice <= 5 THEN
            OUTPUT "Enter number: "
            INPUT num
            
            CASE OF subChoice
                1 : CALL CalculateSquareRoot(num)
                2 : CALL CalculateCubeRoot(num)
                3 : CALL CalculateFactorial(num)
                4 : CALL CalculateAbsoluteValue(num)
                5 : CALL RoundToInteger(num)
            END CASE
        ELSE
            OUTPUT "Invalid choice!"
        END IF
    END WHILE
END PROCEDURE

PROCEDURE CalculateSquareRoot(x : REAL)
    // Calculate square root using Newton's method
    DECLARE guess : REAL
    
    IF x < 0 THEN
        OUTPUT "Error: Cannot calculate square root of negative number!"
    ELSE IF x = 0 THEN
        OUTPUT "√" + x + " = 0"
    ELSE
        guess ← x / 2
        WHILE ABSOLUTE(guess * guess - x) > 0.0001
            guess ← (guess + x / guess) / 2
        END WHILE
        OUTPUT "√" + x + " = " + ROUND(guess, 4)
    END IF
END PROCEDURE

PROCEDURE CalculateCubeRoot(x : REAL)
    // Calculate cube root using Newton's method
    DECLARE guess : REAL
    
    IF x = 0 THEN
        OUTPUT "∛" + x + " = 0"
    ELSE
        guess ← x / 3
        WHILE ABSOLUTE(guess * guess * guess - x) > 0.0001
            guess ← (2 * guess + x / (guess * guess)) / 3
        END WHILE
        OUTPUT "∛" + x + " = " + ROUND(guess, 4)
    END IF
END PROCEDURE

PROCEDURE CalculateFactorial(n : REAL)
    // Calculate factorial
    DECLARE result : INTEGER
    DECLARE i : INTEGER
    
    IF n < 0 OR n ≠ INT(n) THEN
        OUTPUT "Error: Factorial only defined for non-negative integers!"
    ELSE IF n = 0 OR n = 1 THEN
        OUTPUT n + "! = 1"
    ELSE IF n > 12 THEN
        OUTPUT "Error: Number too large for integer calculation!"
    ELSE
        result ← 1
        FOR i ← 2 TO INT(n)
            result ← result * i
        NEXT i
        OUTPUT n + "! = " + result
    END IF
END PROCEDURE

PROCEDURE CalculateAbsoluteValue(x : REAL)
    // Calculate absolute value
    IF x < 0 THEN
        OUTPUT "|" + x + "| = " + (-x)
    ELSE
        OUTPUT "|" + x + "| = " + x
    END IF
END PROCEDURE

PROCEDURE RoundToInteger(x : REAL)
    // Round to nearest integer
    DECLARE rounded : INTEGER
    
    IF x >= 0 THEN
        rounded ← INT(x + 0.5)
    ELSE
        rounded ← INT(x - 0.5)
    END IF
    
    OUTPUT "Round(" + x + ") = " + rounded
END PROCEDURE

PROCEDURE StatisticalOperations()
    // Handle statistical operations
    DECLARE subChoice : INTEGER
    DECLARE data : ARRAY[1:10] OF REAL
    DECLARE count : INTEGER
    
    WHILE TRUE
        OUTPUT ""
        OUTPUT "=== Statistical Operations ==="
        OUTPUT "1. Calculate mean"
        OUTPUT "2. Calculate median"
        OUTPUT "3. Calculate standard deviation"
        OUTPUT "4. Find minimum and maximum"
        OUTPUT "5. Calculate sum and product"
        OUTPUT "6. Back to main menu"
        OUTPUT "Enter your choice (1-6): "
        INPUT subChoice
        
        IF subChoice = 6 THEN
            BREAK
        END IF
        
        IF subChoice >= 1 AND subChoice <= 5 THEN
            count ← GetDataArray(data)
            
            IF count > 0 THEN
                CASE OF subChoice
                    1 : CALL CalculateMean(data, count)
                    2 : CALL CalculateMedian(data, count)
                    3 : CALL CalculateStandardDeviation(data, count)
                    4 : CALL FindMinMax(data, count)
                    5 : CALL CalculateSumAndProduct(data, count)
                END CASE
            END IF
        ELSE
            OUTPUT "Invalid choice!"
        END IF
    END WHILE
END PROCEDURE

FUNCTION GetDataArray(data : ARRAY[1:10] OF REAL) RETURNS INTEGER
    // Get data from user
    DECLARE count : INTEGER
    DECLARE input : REAL
    
    count ← 0
    OUTPUT "Enter numbers (enter -999 to finish, max 10):"
    
    WHILE count < 10
        OUTPUT "Number " + (count + 1) + ": "
        INPUT input
        
        IF input = -999 THEN
            BREAK
        END IF
        
        count ← count + 1
        data[count] ← input
    END WHILE
    
    RETURN count
END FUNCTION

PROCEDURE CalculateMean(data : ARRAY[1:10] OF REAL, count : INTEGER)
    // Calculate mean of data
    DECLARE sum : REAL
    DECLARE i : INTEGER
    
    sum ← 0
    FOR i ← 1 TO count
        sum ← sum + data[i]
    NEXT i
    
    OUTPUT "Mean = " + ROUND(sum / count, 4)
END PROCEDURE

PROCEDURE CalculateMedian(data : ARRAY[1:10] OF REAL, count : INTEGER)
    // Calculate median of data
    DECLARE sorted : ARRAY[1:10] OF REAL
    DECLARE median : REAL
    DECLARE i : INTEGER
    
    // Copy and sort data
    FOR i ← 1 TO count
        sorted[i] ← data[i]
    NEXT i
    CALL BubbleSort(sorted, count)
    
    // Calculate median
    IF count MOD 2 = 0 THEN
        median ← (sorted[count/2] + sorted[count/2 + 1]) / 2
    ELSE
        median ← sorted[(count + 1)/2]
    END IF
    
    OUTPUT "Median = " + ROUND(median, 4)
END PROCEDURE

PROCEDURE CalculateStandardDeviation(data : ARRAY[1:10] OF REAL, count : INTEGER)
    // Calculate standard deviation
    DECLARE mean : REAL
    DECLARE variance : REAL
    DECLARE sum, sumSquares : REAL
    DECLARE i : INTEGER
    
    // Calculate mean
    sum ← 0
    FOR i ← 1 TO count
        sum ← sum + data[i]
    NEXT i
    mean ← sum / count
    
    // Calculate variance
    sumSquares ← 0
    FOR i ← 1 TO count
        sumSquares ← sumSquares + (data[i] - mean)²
    NEXT i
    variance ← sumSquares / count
    
    OUTPUT "Standard Deviation = " + ROUND(√variance, 4)
END PROCEDURE

PROCEDURE FindMinMax(data : ARRAY[1:10] OF REAL, count : INTEGER)
    // Find minimum and maximum values
    DECLARE min, max : REAL
    DECLARE i : INTEGER
    
    min ← data[1]
    max ← data[1]
    
    FOR i ← 2 TO count
        IF data[i] < min THEN
            min ← data[i]
        END IF
        IF data[i] > max THEN
            max ← data[i]
        END IF
    NEXT i
    
    OUTPUT "Minimum = " + min
    OUTPUT "Maximum = " + max
    OUTPUT "Range = " + (max - min)
END PROCEDURE

PROCEDURE CalculateSumAndProduct(data : ARRAY[1:10] OF REAL, count : INTEGER)
    // Calculate sum and product
    DECLARE sum, product : REAL
    DECLARE i : INTEGER
    
    sum ← 0
    product ← 1
    
    FOR i ← 1 TO count
        sum ← sum + data[i]
        product ← product * data[i]
    NEXT i
    
    OUTPUT "Sum = " + sum
    OUTPUT "Product = " + ROUND(product, 4)
END PROCEDURE

PROCEDURE BubbleSort(arr : ARRAY[1:10] OF REAL, size : INTEGER)
    // Simple bubble sort for real numbers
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

PROCEDURE FinancialOperations()
    // Handle financial calculations
    DECLARE subChoice : INTEGER
    
    WHILE TRUE
        OUTPUT ""
        OUTPUT "=== Financial Operations ==="
        OUTPUT "1. Simple interest"
        OUTPUT "2. Compound interest"
        OUTPUT "3. Loan payment calculator"
        OUTPUT "4. Percentage calculations"
        OUTPUT "5. Back to main menu"
        OUTPUT "Enter your choice (1-5): "
        INPUT subChoice
        
        IF subChoice = 5 THEN
            BREAK
        END IF
        
        CASE OF subChoice
            1 : CALL CalculateSimpleInterest()
            2 : CALL CalculateCompoundInterest()
            3 : CALL CalculateLoanPayment()
            4 : CALL CalculatePercentages()
            OTHERWISE : OUTPUT "Invalid choice!"
        END CASE
    END WHILE
END PROCEDURE

PROCEDURE CalculateSimpleInterest()
    // Calculate simple interest
    DECLARE principal, rate, time : REAL
    DECLARE interest, amount : REAL
    
    OUTPUT "Enter principal amount: "
    INPUT principal
    OUTPUT "Enter annual interest rate (%): "
    INPUT rate
    OUTPUT "Enter time in years: "
    INPUT time
    
    interest ← principal * (rate / 100) * time
    amount ← principal + interest
    
    OUTPUT "Simple Interest = " + ROUND(interest, 2)
    OUTPUT "Total Amount = " + ROUND(amount, 2)
END PROCEDURE

PROCEDURE CalculateCompoundInterest()
    // Calculate compound interest
    DECLARE principal, rate, time, frequency : REAL
    DECLARE amount : REAL
    
    OUTPUT "Enter principal amount: "
    INPUT principal
    OUTPUT "Enter annual interest rate (%): "
    INPUT rate
    OUTPUT "Enter time in years: "
    INPUT time
    OUTPUT "Enter compounding frequency (1=annually, 12=monthly): "
    INPUT frequency
    
    amount ← principal * (1 + (rate / 100) / frequency)^(frequency * time)
    
    OUTPUT "Compound Interest = " + ROUND(amount - principal, 2)
    OUTPUT "Total Amount = " + ROUND(amount, 2)
END PROCEDURE

PROCEDURE CalculateLoanPayment()
    // Calculate loan payment
    DECLARE principal, rate, years : REAL
    DECLARE monthlyRate, numPayments, payment : REAL
    
    OUTPUT "Enter loan amount: "
    INPUT principal
    OUTPUT "Enter annual interest rate (%): "
    INPUT rate
    OUTPUT "Enter loan term in years: "
    INPUT years
    
    monthlyRate ← (rate / 100) / 12
    numPayments ← years * 12
    
    IF monthlyRate = 0 THEN
        payment ← principal / numPayments
    ELSE
        payment ← principal * (monthlyRate * (1 + monthlyRate)^numPayments) / ((1 + monthlyRate)^numPayments - 1)
    END IF
    
    OUTPUT "Monthly Payment = " + ROUND(payment, 2)
    OUTPUT "Total Payments = " + ROUND(payment * numPayments, 2)
    OUTPUT "Total Interest = " + ROUND((payment * numPayments) - principal, 2)
END PROCEDURE

PROCEDURE CalculatePercentages()
    // Calculate various percentage operations
    DECLARE subChoice : INTEGER
    DECLARE value, percentage : REAL
    
    OUTPUT "1. Calculate percentage of a number"
    OUTPUT "2. Calculate percentage increase/decrease"
    OUTPUT "3. Calculate original value from percentage"
    OUTPUT "Enter choice (1-3): "
    INPUT subChoice
    
    CASE OF subChoice
        1 : OUTPUT "Enter number: "
            INPUT value
            OUTPUT "Enter percentage: "
            INPUT percentage
            OUTPUT percentage + "% of " + value + " = " + ROUND((percentage / 100) * value, 2)
            
        2 : OUTPUT "Enter original value: "
            INPUT value
            OUTPUT "Enter new value: "
            INPUT percentage
            DECLARE change : REAL
            change ← ((percentage - value) / value) * 100
            OUTPUT "Percentage change = " + ROUND(change, 2) + "%"
            
        3 : OUTPUT "Enter percentage: "
            INPUT percentage
            OUTPUT "Enter result: "
            INPUT value
            OUTPUT "Original value = " + ROUND((value / percentage) * 100, 2)
            
        OTHERWISE : OUTPUT "Invalid choice!"
    END CASE
END PROCEDURE

PROCEDURE UnitConversions()
    // Handle unit conversions
    DECLARE subChoice : INTEGER
    
    WHILE TRUE
        OUTPUT ""
        OUTPUT "=== Unit Conversions ==="
        OUTPUT "1. Temperature conversions"
        OUTPUT "2. Length conversions"
        OUTPUT "3. Weight conversions"
        OUTPUT "4. Area conversions"
        OUTPUT "5. Back to main menu"
        OUTPUT "Enter your choice (1-5): "
        INPUT subChoice
        
        IF subChoice = 5 THEN
            BREAK
        END IF
        
        CASE OF subChoice
            1 : CALL TemperatureConversions()
            2 : CALL LengthConversions()
            3 : CALL WeightConversions()
            4 : CALL AreaConversions()
            OTHERWISE : OUTPUT "Invalid choice!"
        END CASE
    END WHILE
END PROCEDURE

PROCEDURE TemperatureConversions()
    // Handle temperature conversions
    DECLARE subChoice : INTEGER
    DECLARE temp : REAL
    
    OUTPUT "1. Celsius to Fahrenheit"
    OUTPUT "2. Fahrenheit to Celsius"
    OUTPUT "3. Celsius to Kelvin"
    OUTPUT "4. Kelvin to Celsius"
    OUTPUT "Enter choice (1-4): "
    INPUT subChoice
    
    OUTPUT "Enter temperature: "
    INPUT temp
    
    CASE OF subChoice
        1 : OUTPUT temp + "°C = " + ROUND((temp * 9/5) + 32, 2) + "°F"
        2 : OUTPUT temp + "°F = " + ROUND((temp - 32) * 5/9, 2) + "°C"
        3 : OUTPUT temp + "°C = " + ROUND(temp + 273.15, 2) + "K"
        4 : OUTPUT temp + "K = " + ROUND(temp - 273.15, 2) + "°C"
        OTHERWISE : OUTPUT "Invalid choice!"
    END CASE
END PROCEDURE

PROCEDURE LengthConversions()
    // Handle length conversions
    DECLARE subChoice : INTEGER
    DECLARE length : REAL
    
    OUTPUT "1. Meters to feet"
    OUTPUT "2. Feet to meters"
    OUTPUT "3. Kilometers to miles"
    OUTPUT "4. Miles to kilometers"
    OUTPUT "Enter choice (1-4): "
    INPUT subChoice
    
    OUTPUT "Enter length: "
    INPUT length
    
    CASE OF subChoice
        1 : OUTPUT length + " m = " + ROUND(length * 3.28084, 2) + " ft"
        2 : OUTPUT length + " ft = " + ROUND(length * 0.3048, 2) + " m"
        3 : OUTPUT length + " km = " + ROUND(length * 0.621371, 2) + " mi"
        4 : OUTPUT length + " mi = " + ROUND(length * 1.60934, 2) + " km"
        OTHERWISE : OUTPUT "Invalid choice!"
    END CASE
END PROCEDURE

PROCEDURE WeightConversions()
    // Handle weight conversions
    DECLARE subChoice : INTEGER
    DECLARE weight : REAL
    
    OUTPUT "1. Kilograms to pounds"
    OUTPUT "2. Pounds to kilograms"
    OUTPUT "3. Grams to ounces"
    OUTPUT "4. Ounces to grams"
    OUTPUT "Enter choice (1-4): "
    INPUT subChoice
    
    OUTPUT "Enter weight: "
    INPUT weight
    
    CASE OF subChoice
        1 : OUTPUT weight + " kg = " + ROUND(weight * 2.20462, 2) + " lb"
        2 : OUTPUT weight + " lb = " + ROUND(weight * 0.453592, 2) + " kg"
        3 : OUTPUT weight + " g = " + ROUND(weight * 0.035274, 2) + " oz"
        4 : OUTPUT weight + " oz = " + ROUND(weight * 28.3495, 2) + " g"
        OTHERWISE : OUTPUT "Invalid choice!"
    END CASE
END PROCEDURE

PROCEDURE AreaConversions()
    // Handle area conversions
    DECLARE subChoice : INTEGER
    DECLARE area : REAL
    
    OUTPUT "1. Square meters to square feet"
    OUTPUT "2. Square feet to square meters"
    OUTPUT "3. Acres to square meters"
    OUTPUT "4. Square meters to acres"
    OUTPUT "Enter choice (1-4): "
    INPUT subChoice
    
    OUTPUT "Enter area: "
    INPUT area
    
    CASE OF subChoice
        1 : OUTPUT area + " m² = " + ROUND(area * 10.7639, 2) + " ft²"
        2 : OUTPUT area + " ft² = " + ROUND(area * 0.092903, 2) + " m²"
        3 : OUTPUT area + " acres = " + ROUND(area * 4046.86, 2) + " m²"
        4 : OUTPUT area + " m² = " + ROUND(area * 0.000247105, 4) + " acres"
        OTHERWISE : OUTPUT "Invalid choice!"
    END CASE
END PROCEDURE

/*
Expected Output:
=== Modular Calculator ===
1. Basic Operations
2. Scientific Operations
3. Statistical Operations
4. Financial Operations
5. Unit Conversions
6. Exit
Enter your choice (1-6): 1

=== Basic Operations ===
1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Modulo
6. Power
7. Back to main menu
Enter your choice (1-7): 1
Enter first number: 15
Enter second number: 7
15 + 7 = 22

Modular calculator demonstration complete!

Complexity Analysis:
- Time Complexity: O(1) for most operations
- Space Complexity: O(1) - minimal memory usage
- Modular Design: Well-organized procedures for different functionality
*/ 
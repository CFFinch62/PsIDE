// ============================================================================
// ERROR HANDLING EXAMPLES
// ============================================================================
// This file demonstrates robust error handling patterns in pseudocode
// Shows various techniques for validating input, handling exceptions,
// and providing meaningful error messages to users
// ============================================================================

// ============================================================================
// EXAMPLE 1: INPUT VALIDATION WITH ERROR HANDLING
// ============================================================================
// Problem: Create a function that safely reads an integer from user input
// with comprehensive error handling for invalid inputs
// ============================================================================

FUNCTION SafeReadInteger() RETURNS INTEGER
    DECLARE input AS STRING
    DECLARE number AS INTEGER
    DECLARE valid AS BOOLEAN
    
    valid ← FALSE
    
    WHILE NOT valid DO
        OUTPUT "Please enter an integer: "
        INPUT input
        
        // Check if input is empty
        IF input = "" THEN
            OUTPUT "Error: Input cannot be empty. Please try again."
        ELSE
            // Try to convert string to integer
            number ← StringToInteger(input)
            
            // Check if conversion was successful
            IF number = ERROR_VALUE THEN
                OUTPUT "Error: Invalid integer format. Please enter a valid number."
            ELSE
                valid ← TRUE
            ENDIF
        ENDIF
    ENDWHILE
    
    RETURN number
ENDFUNCTION

// ============================================================================
// EXAMPLE 2: DIVISION WITH ZERO ERROR HANDLING
// ============================================================================
// Problem: Create a safe division function that handles division by zero
// and returns appropriate error messages
// ============================================================================

FUNCTION SafeDivision(numerator AS REAL, denominator AS REAL) RETURNS REAL
    DECLARE result AS REAL
    
    // Check for division by zero
    IF denominator = 0 THEN
        OUTPUT "Error: Division by zero is not allowed."
        RETURN ERROR_VALUE
    ELSE
        result ← numerator / denominator
        RETURN result
    ENDIF
ENDFUNCTION

// ============================================================================
// EXAMPLE 3: ARRAY BOUNDS CHECKING
// ============================================================================
// Problem: Create a function that safely accesses array elements
// with bounds checking to prevent index out of range errors
// ============================================================================

FUNCTION SafeArrayAccess(array AS ARRAY OF INTEGER, index AS INTEGER) RETURNS INTEGER
    // Check if index is within valid bounds
    IF index < 0 OR index >= LENGTH(array) THEN
        OUTPUT "Error: Array index " + index + " is out of bounds."
        OUTPUT "Valid range is 0 to " + (LENGTH(array) - 1)
        RETURN ERROR_VALUE
    ELSE
        RETURN array[index]
    ENDIF
ENDFUNCTION

// ============================================================================
// EXAMPLE 4: FILE OPERATION ERROR HANDLING
// ============================================================================
// Problem: Demonstrate error handling for file operations
// including file not found and permission errors
// ============================================================================

PROCEDURE SafeFileRead(filename AS STRING)
    DECLARE file AS FILE
    DECLARE line AS STRING
    DECLARE success AS BOOLEAN
    
    // Try to open the file
    OPENFILE filename FOR READ
    success ← TRUE
    
    // Check if file opened successfully
    IF NOT FILEEXISTS(filename) THEN
        OUTPUT "Error: File '" + filename + "' not found."
        success ← FALSE
    ELSEIF NOT CANREAD(filename) THEN
        OUTPUT "Error: Permission denied. Cannot read file '" + filename + "'"
        success ← FALSE
    ENDIF
    
    IF success THEN
        // Read file contents safely
        WHILE NOT EOF(filename) DO
            READFILE filename, line
            OUTPUT line
        ENDWHILE
        
        CLOSEFILE filename
        OUTPUT "File read successfully."
    ELSE
        OUTPUT "File operation failed."
    ENDIF
ENDPROCEDURE

// ============================================================================
// EXAMPLE 5: COMPREHENSIVE CALCULATOR WITH ERROR HANDLING
// ============================================================================
// Problem: Create a calculator that handles various types of errors
// including invalid operations, overflow, and invalid inputs
// ============================================================================

PROCEDURE RobustCalculator()
    DECLARE num1, num2 AS REAL
    DECLARE operation AS STRING
    DECLARE result AS REAL
    DECLARE continue AS BOOLEAN
    
    continue ← TRUE
    
    WHILE continue DO
        OUTPUT "=== Robust Calculator ==="
        OUTPUT "Enter first number: "
        num1 ← SafeReadReal()
        
        OUTPUT "Enter operation (+, -, *, /, ^): "
        INPUT operation
        
        OUTPUT "Enter second number: "
        num2 ← SafeReadReal()
        
        // Validate operation
        IF operation = "+" THEN
            result ← num1 + num2
        ELSEIF operation = "-" THEN
            result ← num1 - num2
        ELSEIF operation = "*" THEN
            result ← num1 * num2
        ELSEIF operation = "/" THEN
            result ← SafeDivision(num1, num2)
        ELSEIF operation = "^" THEN
            result ← SafePower(num1, num2)
        ELSE
            OUTPUT "Error: Invalid operation '" + operation + "'"
            result ← ERROR_VALUE
        ENDIF
        
        // Check for calculation errors
        IF result = ERROR_VALUE THEN
            OUTPUT "Calculation failed due to an error."
        ELSE
            OUTPUT "Result: " + num1 + " " + operation + " " + num2 + " = " + result
        ENDIF
        
        OUTPUT "Continue? (y/n): "
        INPUT continue
    ENDWHILE
ENDPROCEDURE

// ============================================================================
// HELPER FUNCTIONS
// ============================================================================

FUNCTION SafeReadReal() RETURNS REAL
    DECLARE input AS STRING
    DECLARE number AS REAL
    DECLARE valid AS BOOLEAN
    
    valid ← FALSE
    
    WHILE NOT valid DO
        INPUT input
        
        // Check if input is empty
        IF input = "" THEN
            OUTPUT "Error: Input cannot be empty. Please try again."
        ELSE
            // Try to convert string to real
            number ← StringToReal(input)
            
            // Check if conversion was successful
            IF number = ERROR_VALUE THEN
                OUTPUT "Error: Invalid number format. Please enter a valid number."
            ELSE
                valid ← TRUE
            ENDIF
        ENDIF
    ENDWHILE
    
    RETURN number
ENDFUNCTION

FUNCTION SafePower(base AS REAL, exponent AS REAL) RETURNS REAL
    DECLARE result AS REAL
    
    // Check for invalid power operations
    IF base = 0 AND exponent <= 0 THEN
        OUTPUT "Error: 0^0 or 0^(negative) is undefined."
        RETURN ERROR_VALUE
    ELSEIF base < 0 AND exponent ≠ INT(exponent) THEN
        OUTPUT "Error: Negative base with non-integer exponent is not a real number."
        RETURN ERROR_VALUE
    ELSE
        result ← base ^ exponent
        
        // Check for overflow
        IF result > MAX_REAL OR result < MIN_REAL THEN
            OUTPUT "Error: Result is too large or too small (overflow/underflow)."
            RETURN ERROR_VALUE
        ELSE
            RETURN result
        ENDIF
    ENDIF
ENDFUNCTION

// ============================================================================
// EXAMPLE 6: ERROR LOGGING SYSTEM
// ============================================================================
// Problem: Create a simple error logging system that records
// errors with timestamps and severity levels
// ============================================================================

PROCEDURE LogError(message AS STRING, severity AS STRING)
    DECLARE timestamp AS STRING
    DECLARE logEntry AS STRING
    DECLARE logFile AS FILE
    
    // Get current timestamp
    timestamp ← GetCurrentTime()
    
    // Create log entry
    logEntry ← "[" + timestamp + "] " + severity + ": " + message
    
    // Write to log file
    OPENFILE "error_log.txt" FOR APPEND
    WRITEFILE "error_log.txt", logEntry
    CLOSEFILE "error_log.txt"
    
    // Also display to user if high severity
    IF severity = "CRITICAL" OR severity = "ERROR" THEN
        OUTPUT logEntry
    ENDIF
ENDPROCEDURE

// ============================================================================
// EXAMPLE 7: VALIDATION FUNCTIONS
// ============================================================================
// Problem: Create reusable validation functions for common data types
// ============================================================================

FUNCTION IsValidEmail(email AS STRING) RETURNS BOOLEAN
    DECLARE hasAtSymbol AS BOOLEAN
    DECLARE hasDot AS BOOLEAN
    DECLARE atPosition, dotPosition AS INTEGER
    
    // Check if email contains @ symbol
    atPosition ← FIND(email, "@")
    hasAtSymbol ← atPosition > 0
    
    // Check if email contains dot after @
    IF hasAtSymbol THEN
        dotPosition ← FIND(SUBSTRING(email, atPosition + 1, LENGTH(email)), ".")
        hasDot ← dotPosition > 0
    ELSE
        hasDot ← FALSE
    ENDIF
    
    // Basic email validation
    IF NOT hasAtSymbol THEN
        LogError("Email missing @ symbol", "WARNING")
        RETURN FALSE
    ELSEIF NOT hasDot THEN
        LogError("Email missing domain extension", "WARNING")
        RETURN FALSE
    ELSEIF LENGTH(email) < 5 THEN
        LogError("Email too short", "WARNING")
        RETURN FALSE
    ELSE
        RETURN TRUE
    ENDIF
ENDFUNCTION

FUNCTION IsValidAge(age AS INTEGER) RETURNS BOOLEAN
    IF age < 0 THEN
        LogError("Age cannot be negative", "ERROR")
        RETURN FALSE
    ELSEIF age > 150 THEN
        LogError("Age seems unrealistic", "WARNING")
        RETURN FALSE
    ELSE
        RETURN TRUE
    ENDIF
ENDFUNCTION

// ============================================================================
// MAIN PROGRAM DEMONSTRATION
// ============================================================================

PROCEDURE Main()
    DECLARE choice AS INTEGER
    
    OUTPUT "=== Error Handling Examples ==="
    OUTPUT "1. Safe Integer Input"
    OUTPUT "2. Safe Division"
    OUTPUT "3. Array Bounds Check"
    OUTPUT "4. File Error Handling"
    OUTPUT "5. Robust Calculator"
    OUTPUT "6. Email Validation"
    OUTPUT "7. Age Validation"
    OUTPUT "0. Exit"
    
    OUTPUT "Enter your choice: "
    choice ← SafeReadInteger()
    
    CASE choice OF
        1: OUTPUT "Safe integer input: " + SafeReadInteger()
        2: OUTPUT "10 / 0 = " + SafeDivision(10, 0)
        3: 
            DECLARE testArray AS ARRAY OF INTEGER
            testArray ← [1, 2, 3, 4, 5]
            OUTPUT "Array[10] = " + SafeArrayAccess(testArray, 10)
        4: SafeFileRead("nonexistent_file.txt")
        5: RobustCalculator()
        6: 
            IF IsValidEmail("test@example.com") THEN
                OUTPUT "Valid email"
            ELSE
                OUTPUT "Invalid email"
            ENDIF
        7: 
            IF IsValidAge(200) THEN
                OUTPUT "Valid age"
            ELSE
                OUTPUT "Invalid age"
            ENDIF
        0: OUTPUT "Goodbye!"
        OTHERWISE: OUTPUT "Invalid choice"
    ENDCASE
ENDPROCEDURE

// ============================================================================
// EXPECTED OUTPUTS
// ============================================================================
// Example 1: SafeReadInteger()
// Input: "abc" → Output: "Error: Invalid integer format. Please enter a valid number."
// Input: "123" → Output: Returns 123
//
// Example 2: SafeDivision(10, 0)
// Output: "Error: Division by zero is not allowed."
//
// Example 3: SafeArrayAccess([1,2,3], 5)
// Output: "Error: Array index 5 is out of bounds. Valid range is 0 to 2"
//
// Example 4: SafeFileRead("nonexistent.txt")
// Output: "Error: File 'nonexistent.txt' not found."
//
// Example 5: RobustCalculator()
// Demonstrates comprehensive error handling for all operations
//
// Example 6: IsValidEmail("invalid-email")
// Output: "Email missing @ symbol" (logged)
//
// Example 7: IsValidAge(200)
// Output: "Age seems unrealistic" (logged)
// ============================================================================

// ============================================================================
// COMPLEXITY ANALYSIS
// ============================================================================
// Time Complexity:
// - SafeReadInteger(): O(1) average case, O(n) worst case (user keeps entering invalid input)
// - SafeDivision(): O(1)
// - SafeArrayAccess(): O(1)
// - SafeFileRead(): O(n) where n is file size
// - IsValidEmail(): O(n) where n is email length
// - IsValidAge(): O(1)
//
// Space Complexity:
// - Most functions: O(1) additional space
// - SafeFileRead(): O(n) where n is file size
// - Logging system: O(1) per log entry
// ============================================================================ 
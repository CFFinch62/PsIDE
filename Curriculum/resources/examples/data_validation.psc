PROGRAM DataValidation
    // Comprehensive data validation demonstration
    // Demonstrates: Input validation, Error handling, Data verification
    
    DECLARE choice : INTEGER
    
    OUTPUT "=== Data Validation System ==="
    OUTPUT "1. Numeric validation"
    OUTPUT "2. String validation"
    OUTPUT "3. Date validation"
    OUTPUT "4. Email validation"
    OUTPUT "5. Password validation"
    OUTPUT "6. Form validation"
    OUTPUT "Enter your choice (1-6): "
    INPUT choice
    
    CASE OF choice
        1 : CALL NumericValidation()
        2 : CALL StringValidation()
        3 : CALL DateValidation()
        4 : CALL EmailValidation()
        5 : CALL PasswordValidation()
        6 : CALL FormValidation()
        OTHERWISE : OUTPUT "Invalid choice! Using numeric validation."
                   CALL NumericValidation()
    END CASE
    
    OUTPUT "Data validation demonstration complete!"
END PROGRAM

PROCEDURE NumericValidation()
    // Demonstrate numeric input validation
    DECLARE input : STRING
    DECLARE number : REAL
    DECLARE valid : BOOLEAN
    
    OUTPUT ""
    OUTPUT "=== Numeric Validation ==="
    
    OUTPUT "Enter a number: "
    INPUT input
    
    // Validate numeric input
    valid ← IS_NUMERIC(input)
    
    IF valid THEN
        number ← CONVERT_TO_REAL(input)
        OUTPUT "Valid number: " + number
        
        // Additional numeric checks
        IF IS_INTEGER(number) THEN
            OUTPUT "Type: Integer"
        ELSE
            OUTPUT "Type: Real number"
        END IF
        
        IF number > 0 THEN
            OUTPUT "Sign: Positive"
        ELSE IF number < 0 THEN
            OUTPUT "Sign: Negative"
        ELSE
            OUTPUT "Sign: Zero"
        END IF
        
        IF number >= 0 AND number <= 100 THEN
            OUTPUT "Range: Within 0-100"
        ELSE
            OUTPUT "Range: Outside 0-100"
        END IF
        
    ELSE
        OUTPUT "Error: Invalid numeric input!"
    END IF
    
    // Range validation example
    OUTPUT ""
    OUTPUT "Enter a number between 1 and 50: "
    INPUT input
    
    IF IS_NUMERIC(input) THEN
        number ← CONVERT_TO_REAL(input)
        IF number >= 1 AND number <= 50 THEN
            OUTPUT "Valid range: " + number
        ELSE
            OUTPUT "Error: Number must be between 1 and 50!"
        END IF
    ELSE
        OUTPUT "Error: Invalid numeric input!"
    END IF
END PROCEDURE

FUNCTION IS_NUMERIC(str : STRING) RETURNS BOOLEAN
    // Check if string represents a valid number
    DECLARE i : INTEGER
    DECLARE char : STRING
    DECLARE hasDigit : BOOLEAN
    DECLARE hasDecimal : BOOLEAN
    
    IF LENGTH(str) = 0 THEN
        RETURN FALSE
    END IF
    
    hasDigit ← FALSE
    hasDecimal ← FALSE
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        
        IF char >= "0" AND char <= "9" THEN
            hasDigit ← TRUE
        ELSE IF char = "." AND NOT hasDecimal THEN
            hasDecimal ← TRUE
        ELSE IF char = "-" AND i = 1 THEN
            // Allow negative sign at beginning
        ELSE IF char = "+" AND i = 1 THEN
            // Allow positive sign at beginning
        ELSE
            RETURN FALSE
        END IF
    NEXT i
    
    RETURN hasDigit
END FUNCTION

FUNCTION CONVERT_TO_REAL(str : STRING) RETURNS REAL
    // Convert string to real number
    // This is a simplified conversion
    DECLARE result : REAL
    DECLARE i : INTEGER
    DECLARE char : STRING
    DECLARE decimal : BOOLEAN
    DECLARE decimalPlaces : INTEGER
    
    result ← 0
    decimal ← FALSE
    decimalPlaces ← 0
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        
        IF char = "." THEN
            decimal ← TRUE
        ELSE IF char >= "0" AND char <= "9" THEN
            IF decimal THEN
                decimalPlaces ← decimalPlaces + 1
                result ← result + (ASC(char) - ASC("0")) / (10^decimalPlaces)
            ELSE
                result ← result * 10 + (ASC(char) - ASC("0"))
            END IF
        END IF
    NEXT i
    
    // Handle negative numbers
    IF CHAR_AT(str, 1) = "-" THEN
        result ← -result
    END IF
    
    RETURN result
END FUNCTION

FUNCTION IS_INTEGER(num : REAL) RETURNS BOOLEAN
    // Check if real number is actually an integer
    RETURN num = INT(num)
END FUNCTION

PROCEDURE StringValidation()
    // Demonstrate string input validation
    DECLARE input : STRING
    
    OUTPUT ""
    OUTPUT "=== String Validation ==="
    
    OUTPUT "Enter a string: "
    INPUT input
    
    OUTPUT "String: '" + input + "'"
    OUTPUT "Length: " + LENGTH(input) + " characters"
    
    // Basic string checks
    IF IS_EMPTY(input) THEN
        OUTPUT "Status: Empty string"
    ELSE
        OUTPUT "Status: Non-empty string"
    END IF
    
    IF IS_ALPHABETIC(input) THEN
        OUTPUT "Type: Alphabetic only"
    ELSE IF IS_ALPHANUMERIC(input) THEN
        OUTPUT "Type: Alphanumeric"
    ELSE IF IS_NUMERIC(input) THEN
        OUTPUT "Type: Numeric"
    ELSE
        OUTPUT "Type: Mixed characters"
    END IF
    
    // Length validation
    IF LENGTH(input) < 3 THEN
        OUTPUT "Warning: String is too short (minimum 3 characters)"
    ELSE IF LENGTH(input) > 50 THEN
        OUTPUT "Warning: String is too long (maximum 50 characters)"
    ELSE
        OUTPUT "Length: Acceptable"
    END IF
    
    // Case analysis
    DECLARE upper, lower : INTEGER
    upper ← COUNT_UPPERCASE(input)
    lower ← COUNT_LOWERCASE(input)
    
    OUTPUT "Uppercase letters: " + upper
    OUTPUT "Lowercase letters: " + lower
    
    IF upper = 0 AND lower > 0 THEN
        OUTPUT "Case: All lowercase"
    ELSE IF lower = 0 AND upper > 0 THEN
        OUTPUT "Case: All uppercase"
    ELSE IF upper > 0 AND lower > 0 THEN
        OUTPUT "Case: Mixed case"
    ELSE
        OUTPUT "Case: No letters"
    END IF
END PROCEDURE

FUNCTION IS_EMPTY(str : STRING) RETURNS BOOLEAN
    // Check if string is empty
    RETURN LENGTH(str) = 0
END FUNCTION

FUNCTION IS_ALPHABETIC(str : STRING) RETURNS BOOLEAN
    // Check if string contains only letters
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    IF IS_EMPTY(str) THEN
        RETURN FALSE
    END IF
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF NOT IS_LETTER(char) AND char ≠ " " THEN
            RETURN FALSE
        END IF
    NEXT i
    
    RETURN TRUE
END FUNCTION

FUNCTION IS_ALPHANUMERIC(str : STRING) RETURNS BOOLEAN
    // Check if string contains only letters and digits
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    IF IS_EMPTY(str) THEN
        RETURN FALSE
    END IF
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF NOT IS_LETTER(char) AND NOT IS_DIGIT(char) AND char ≠ " " THEN
            RETURN FALSE
        END IF
    NEXT i
    
    RETURN TRUE
END FUNCTION

FUNCTION IS_LETTER(char : STRING) RETURNS BOOLEAN
    // Check if character is a letter
    RETURN (char >= "A" AND char <= "Z") OR (char >= "a" AND char <= "z")
END FUNCTION

FUNCTION IS_DIGIT(char : STRING) RETURNS BOOLEAN
    // Check if character is a digit
    RETURN char >= "0" AND char <= "9"
END FUNCTION

FUNCTION COUNT_UPPERCASE(str : STRING) RETURNS INTEGER
    // Count uppercase letters
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    count ← 0
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char >= "A" AND char <= "Z" THEN
            count ← count + 1
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

FUNCTION COUNT_LOWERCASE(str : STRING) RETURNS INTEGER
    // Count lowercase letters
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    count ← 0
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char >= "a" AND char <= "z" THEN
            count ← count + 1
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

PROCEDURE DateValidation()
    // Demonstrate date validation
    DECLARE day, month, year : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Date Validation ==="
    
    OUTPUT "Enter day (1-31): "
    INPUT day
    OUTPUT "Enter month (1-12): "
    INPUT month
    OUTPUT "Enter year (1900-2100): "
    INPUT year
    
    // Validate date components
    DECLARE validDay, validMonth, validYear : BOOLEAN
    DECLARE validDate : BOOLEAN
    
    validDay ← day >= 1 AND day <= 31
    validMonth ← month >= 1 AND month <= 12
    validYear ← year >= 1900 AND year <= 2100
    
    IF NOT validDay THEN
        OUTPUT "Error: Invalid day!"
    END IF
    
    IF NOT validMonth THEN
        OUTPUT "Error: Invalid month!"
    END IF
    
    IF NOT validYear THEN
        OUTPUT "Error: Invalid year!"
    END IF
    
    // Check if date is valid
    validDate ← IS_VALID_DATE(day, month, year)
    
    IF validDate THEN
        OUTPUT "Valid date: " + day + "/" + month + "/" + year
        
        // Additional date information
        IF IS_LEAP_YEAR(year) THEN
            OUTPUT "Year: Leap year"
        ELSE
            OUTPUT "Year: Common year"
        END IF
        
        OUTPUT "Month: " + GET_MONTH_NAME(month)
        OUTPUT "Day of week: " + GET_DAY_OF_WEEK(day, month, year)
        
    ELSE
        OUTPUT "Error: Invalid date combination!"
    END IF
END PROCEDURE

FUNCTION IS_VALID_DATE(day : INTEGER, month : INTEGER, year : INTEGER) RETURNS BOOLEAN
    // Check if date combination is valid
    DECLARE daysInMonth : INTEGER
    
    // Basic range checks
    IF day < 1 OR month < 1 OR month > 12 OR year < 1900 OR year > 2100 THEN
        RETURN FALSE
    END IF
    
    // Get days in month
    daysInMonth ← GET_DAYS_IN_MONTH(month, year)
    
    // Check if day is valid for the month
    RETURN day <= daysInMonth
END FUNCTION

FUNCTION GET_DAYS_IN_MONTH(month : INTEGER, year : INTEGER) RETURNS INTEGER
    // Get number of days in a month
    CASE OF month
        1, 3, 5, 7, 8, 10, 12 : RETURN 31
        4, 6, 9, 11 : RETURN 30
        2 : IF IS_LEAP_YEAR(year) THEN
                RETURN 29
            ELSE
                RETURN 28
            END IF
        OTHERWISE : RETURN 0
    END CASE
END FUNCTION

FUNCTION IS_LEAP_YEAR(year : INTEGER) RETURNS BOOLEAN
    // Check if year is a leap year
    RETURN (year MOD 4 = 0 AND year MOD 100 ≠ 0) OR (year MOD 400 = 0)
END FUNCTION

FUNCTION GET_MONTH_NAME(month : INTEGER) RETURNS STRING
    // Get month name
    CASE OF month
        1 : RETURN "January"
        2 : RETURN "February"
        3 : RETURN "March"
        4 : RETURN "April"
        5 : RETURN "May"
        6 : RETURN "June"
        7 : RETURN "July"
        8 : RETURN "August"
        9 : RETURN "September"
        10 : RETURN "October"
        11 : RETURN "November"
        12 : RETURN "December"
        OTHERWISE : RETURN "Invalid"
    END CASE
END FUNCTION

FUNCTION GET_DAY_OF_WEEK(day : INTEGER, month : INTEGER, year : INTEGER) RETURNS STRING
    // Get day of week (simplified calculation)
    // This is a basic implementation - real calculation would be more complex
    DECLARE dayNames : ARRAY[1:7] OF STRING
    DECLARE dayOfWeek : INTEGER
    
    dayNames[1] ← "Sunday"
    dayNames[2] ← "Monday"
    dayNames[3] ← "Tuesday"
    dayNames[4] ← "Wednesday"
    dayNames[5] ← "Thursday"
    dayNames[6] ← "Friday"
    dayNames[7] ← "Saturday"
    
    // Simple calculation (not accurate for all dates)
    dayOfWeek ← (day + month + year) MOD 7 + 1
    
    RETURN dayNames[dayOfWeek]
END FUNCTION

PROCEDURE EmailValidation()
    // Demonstrate email validation
    DECLARE email : STRING
    
    OUTPUT ""
    OUTPUT "=== Email Validation ==="
    
    OUTPUT "Enter email address: "
    INPUT email
    
    OUTPUT "Email: '" + email + "'"
    
    // Validate email format
    IF IS_VALID_EMAIL(email) THEN
        OUTPUT "Status: Valid email format"
        
        // Extract components
        DECLARE username, domain : STRING
        CALL EXTRACT_EMAIL_PARTS(email, username, domain)
        
        OUTPUT "Username: " + username
        OUTPUT "Domain: " + domain
        
        // Additional checks
        IF LENGTH(username) < 3 THEN
            OUTPUT "Warning: Username is very short"
        END IF
        
        IF LENGTH(domain) < 5 THEN
            OUTPUT "Warning: Domain is very short"
        END IF
        
    ELSE
        OUTPUT "Status: Invalid email format"
        OUTPUT "Requirements:"
        OUTPUT "- Must contain @ symbol"
        OUTPUT "- Username before @"
        OUTPUT "- Domain after @"
        OUTPUT "- No spaces allowed"
    END IF
END PROCEDURE

FUNCTION IS_VALID_EMAIL(email : STRING) RETURNS BOOLEAN
    // Check if email format is valid
    DECLARE atPosition : INTEGER
    DECLARE username, domain : STRING
    
    // Check for @ symbol
    atPosition ← FIND_CHAR(email, "@")
    
    IF atPosition = 0 THEN
        RETURN FALSE
    END IF
    
    // Extract username and domain
    username ← SUBSTRING(email, 1, atPosition - 1)
    domain ← SUBSTRING(email, atPosition + 1, LENGTH(email))
    
    // Basic validation
    IF LENGTH(username) < 1 OR LENGTH(domain) < 1 THEN
        RETURN FALSE
    END IF
    
    // Check for spaces
    IF CONTAINS(email, " ") THEN
        RETURN FALSE
    END IF
    
    // Check for multiple @ symbols
    DECLARE atCount : INTEGER
    atCount ← COUNT_CHAR(email, "@")
    
    IF atCount ≠ 1 THEN
        RETURN FALSE
    END IF
    
    RETURN TRUE
END FUNCTION

PROCEDURE EXTRACT_EMAIL_PARTS(email : STRING, username : STRING, domain : STRING)
    // Extract username and domain from email
    DECLARE atPosition : INTEGER
    
    atPosition ← FIND_CHAR(email, "@")
    
    IF atPosition > 0 THEN
        username ← SUBSTRING(email, 1, atPosition - 1)
        domain ← SUBSTRING(email, atPosition + 1, LENGTH(email))
    ELSE
        username ← ""
        domain ← ""
    END IF
END PROCEDURE

FUNCTION FIND_CHAR(str : STRING, char : STRING) RETURNS INTEGER
    // Find position of character in string
    DECLARE i : INTEGER
    
    FOR i ← 1 TO LENGTH(str)
        IF CHAR_AT(str, i) = char THEN
            RETURN i
        END IF
    NEXT i
    
    RETURN 0  // Not found
END FUNCTION

FUNCTION COUNT_CHAR(str : STRING, char : STRING) RETURNS INTEGER
    // Count occurrences of character in string
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    
    count ← 0
    FOR i ← 1 TO LENGTH(str)
        IF CHAR_AT(str, i) = char THEN
            count ← count + 1
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

PROCEDURE PasswordValidation()
    // Demonstrate password validation
    DECLARE password : STRING
    
    OUTPUT ""
    OUTPUT "=== Password Validation ==="
    
    OUTPUT "Enter password: "
    INPUT password
    
    OUTPUT "Password: '" + password + "'"
    
    // Validate password strength
    DECLARE score : INTEGER
    DECLARE feedback : STRING
    
    score ← CALCULATE_PASSWORD_STRENGTH(password, feedback)
    
    OUTPUT "Password strength: " + score + "/10"
    OUTPUT "Feedback: " + feedback
    
    // Detailed analysis
    CALL ANALYZE_PASSWORD(password)
    
    // Recommendations
    IF score < 5 THEN
        OUTPUT "Recommendations:"
        OUTPUT "- Use at least 8 characters"
        OUTPUT "- Include uppercase and lowercase letters"
        OUTPUT "- Include numbers and special characters"
        OUTPUT "- Avoid common words"
    END IF
END PROCEDURE

FUNCTION CALCULATE_PASSWORD_STRENGTH(password : STRING, feedback : STRING) RETURNS INTEGER
    // Calculate password strength score
    DECLARE score : INTEGER
    DECLARE hasUpper, hasLower, hasDigit, hasSpecial : BOOLEAN
    DECLARE length : INTEGER
    
    score ← 0
    length ← LENGTH(password)
    
    // Length check
    IF length >= 8 THEN
        score ← score + 2
    ELSE IF length >= 6 THEN
        score ← score + 1
    END IF
    
    // Character type checks
    hasUpper ← HAS_UPPERCASE(password)
    hasLower ← HAS_LOWERCASE(password)
    hasDigit ← HAS_DIGIT(password)
    hasSpecial ← HAS_SPECIAL_CHAR(password)
    
    IF hasUpper THEN score ← score + 1
    IF hasLower THEN score ← score + 1
    IF hasDigit THEN score ← score + 1
    IF hasSpecial THEN score ← score + 1
    
    // Complexity bonus
    IF hasUpper AND hasLower AND hasDigit AND hasSpecial THEN
        score ← score + 2
    END IF
    
    // Length bonus
    IF length >= 12 THEN
        score ← score + 1
    END IF
    
    // Set feedback
    IF score >= 8 THEN
        feedback ← "Strong password"
    ELSE IF score >= 6 THEN
        feedback ← "Moderate password"
    ELSE IF score >= 4 THEN
        feedback ← "Weak password"
    ELSE
        feedback ← "Very weak password"
    END IF
    
    RETURN score
END FUNCTION

FUNCTION HAS_UPPERCASE(str : STRING) RETURNS BOOLEAN
    // Check if string has uppercase letters
    RETURN COUNT_UPPERCASE(str) > 0
END FUNCTION

FUNCTION HAS_LOWERCASE(str : STRING) RETURNS BOOLEAN
    // Check if string has lowercase letters
    RETURN COUNT_LOWERCASE(str) > 0
END FUNCTION

FUNCTION HAS_DIGIT(str : STRING) RETURNS BOOLEAN
    // Check if string has digits
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char >= "0" AND char <= "9" THEN
            RETURN TRUE
        END IF
    NEXT i
    
    RETURN FALSE
END FUNCTION

FUNCTION HAS_SPECIAL_CHAR(str : STRING) RETURNS BOOLEAN
    // Check if string has special characters
    DECLARE i : INTEGER
    DECLARE char : STRING
    DECLARE specialChars : STRING
    
    specialChars ← "!@#$%^&*()_+-=[]{}|;:,.<>?"
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF CONTAINS(specialChars, char) THEN
            RETURN TRUE
        END IF
    NEXT i
    
    RETURN FALSE
END FUNCTION

PROCEDURE ANALYZE_PASSWORD(password : STRING)
    // Analyze password characteristics
    DECLARE length : INTEGER
    DECLARE upper, lower, digit, special : INTEGER
    
    length ← LENGTH(password)
    upper ← COUNT_UPPERCASE(password)
    lower ← COUNT_LOWERCASE(password)
    digit ← COUNT_DIGITS(password)
    special ← COUNT_SPECIAL_CHARS(password)
    
    OUTPUT ""
    OUTPUT "Password Analysis:"
    OUTPUT "Length: " + length + " characters"
    OUTPUT "Uppercase letters: " + upper
    OUTPUT "Lowercase letters: " + lower
    OUTPUT "Digits: " + digit
    OUTPUT "Special characters: " + special
    
    // Character distribution
    IF length > 0 THEN
        OUTPUT "Character distribution:"
        OUTPUT "  Letters: " + ROUND(((upper + lower) / length) * 100, 1) + "%"
        OUTPUT "  Digits: " + ROUND((digit / length) * 100, 1) + "%"
        OUTPUT "  Special: " + ROUND((special / length) * 100, 1) + "%"
    END IF
END PROCEDURE

FUNCTION COUNT_DIGITS(str : STRING) RETURNS INTEGER
    // Count digits in string
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    count ← 0
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char >= "0" AND char <= "9" THEN
            count ← count + 1
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

FUNCTION COUNT_SPECIAL_CHARS(str : STRING) RETURNS INTEGER
    // Count special characters in string
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE char : STRING
    DECLARE specialChars : STRING
    
    count ← 0
    specialChars ← "!@#$%^&*()_+-=[]{}|;:,.<>?"
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF CONTAINS(specialChars, char) THEN
            count ← count + 1
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

PROCEDURE FormValidation()
    // Demonstrate complete form validation
    DECLARE name, email, phone : STRING
    DECLARE age : INTEGER
    DECLARE valid : BOOLEAN
    
    OUTPUT ""
    OUTPUT "=== Form Validation ==="
    
    valid ← TRUE
    
    // Name validation
    OUTPUT "Enter full name: "
    INPUT name
    IF NOT IS_VALID_NAME(name) THEN
        OUTPUT "Error: Invalid name format!"
        valid ← FALSE
    END IF
    
    // Email validation
    OUTPUT "Enter email: "
    INPUT email
    IF NOT IS_VALID_EMAIL(email) THEN
        OUTPUT "Error: Invalid email format!"
        valid ← FALSE
    END IF
    
    // Phone validation
    OUTPUT "Enter phone number: "
    INPUT phone
    IF NOT IS_VALID_PHONE(phone) THEN
        OUTPUT "Error: Invalid phone format!"
        valid ← FALSE
    END IF
    
    // Age validation
    OUTPUT "Enter age: "
    INPUT age
    IF age < 13 OR age > 120 THEN
        OUTPUT "Error: Age must be between 13 and 120!"
        valid ← FALSE
    END IF
    
    // Final result
    OUTPUT ""
    IF valid THEN
        OUTPUT "Form validation: PASSED"
        OUTPUT "All fields are valid!"
    ELSE
        OUTPUT "Form validation: FAILED"
        OUTPUT "Please correct the errors above."
    END IF
END PROCEDURE

FUNCTION IS_VALID_NAME(name : STRING) RETURNS BOOLEAN
    // Validate name format
    DECLARE length : INTEGER
    DECLARE wordCount : INTEGER
    
    length ← LENGTH(name)
    wordCount ← COUNT_WORDS(name)
    
    // Basic checks
    IF length < 2 OR length > 50 THEN
        RETURN FALSE
    END IF
    
    IF wordCount < 2 THEN
        RETURN FALSE
    END IF
    
    // Check for valid characters
    IF NOT IS_ALPHABETIC(name) THEN
        RETURN FALSE
    END IF
    
    RETURN TRUE
END FUNCTION

FUNCTION IS_VALID_PHONE(phone : STRING) RETURNS BOOLEAN
    // Validate phone number format
    DECLARE digits : INTEGER
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    digits ← 0
    
    FOR i ← 1 TO LENGTH(phone)
        char ← CHAR_AT(phone, i)
        IF char >= "0" AND char <= "9" THEN
            digits ← digits + 1
        ELSE IF char ≠ " " AND char ≠ "-" AND char ≠ "(" AND char ≠ ")" THEN
            RETURN FALSE
        END IF
    NEXT i
    
    // Check for reasonable number of digits
    RETURN digits >= 10 AND digits <= 15
END FUNCTION

FUNCTION COUNT_WORDS(text : STRING) RETURNS INTEGER
    // Count words in text
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE inWord : BOOLEAN
    DECLARE char : STRING
    
    count ← 0
    inWord ← FALSE
    
    FOR i ← 1 TO LENGTH(text)
        char ← CHAR_AT(text, i)
        IF char = " " THEN
            inWord ← FALSE
        ELSE IF NOT inWord THEN
            count ← count + 1
            inWord ← TRUE
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

FUNCTION LENGTH(str : STRING) RETURNS INTEGER
    // Calculate string length
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    
    count ← 0
    i ← 1
    
    WHILE i <= 1000  // Safety limit
        IF CHAR_AT(str, i) = "" THEN
            BREAK
        END IF
        count ← count + 1
        i ← i + 1
    END WHILE
    
    RETURN count
END FUNCTION

FUNCTION CHAR_AT(str : STRING, pos : INTEGER) RETURNS STRING
    // Get character at specific position
    // This is a simplified version
    IF pos < 1 OR pos > LENGTH(str) THEN
        RETURN ""
    ELSE
        RETURN SUBSTRING(str, pos, pos)
    END IF
END FUNCTION

FUNCTION SUBSTRING(str : STRING, start : INTEGER, end : INTEGER) RETURNS STRING
    // Extract substring from start to end position
    DECLARE result : STRING
    DECLARE i : INTEGER
    
    result ← ""
    
    IF start < 1 OR end < start OR start > LENGTH(str) THEN
        RETURN ""
    END IF
    
    FOR i ← start TO end
        IF i <= LENGTH(str) THEN
            result ← result + CHAR_AT(str, i)
        END IF
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION CONTAINS(str : STRING, substr : STRING) RETURNS BOOLEAN
    // Check if string contains substring
    DECLARE len1, len2 : INTEGER
    DECLARE i, j : INTEGER
    DECLARE found : BOOLEAN
    
    len1 ← LENGTH(str)
    len2 ← LENGTH(substr)
    
    IF len2 > len1 THEN
        RETURN FALSE
    END IF
    
    FOR i ← 1 TO (len1 - len2 + 1)
        found ← TRUE
        FOR j ← 1 TO len2
            IF CHAR_AT(str, i + j - 1) ≠ CHAR_AT(substr, j) THEN
                found ← FALSE
                BREAK
            END IF
        NEXT j
        IF found THEN
            RETURN TRUE
        END IF
    NEXT i
    
    RETURN FALSE
END FUNCTION

/*
Expected Output:
=== Data Validation System ===
1. Numeric validation
2. String validation
3. Date validation
4. Email validation
5. Password validation
6. Form validation
Enter your choice (1-6): 1

=== Numeric Validation ===
Enter a number: 42.5
Valid number: 42.5
Type: Real number
Sign: Positive
Range: Within 0-100

Data validation demonstration complete!

Complexity Analysis:
- Time Complexity: O(n) for string operations
- Space Complexity: O(1) - minimal memory usage
- Validation: Comprehensive input validation with error handling
*/ 
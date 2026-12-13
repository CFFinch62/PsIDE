PROGRAM StringUtilities
    // String manipulation utility functions
    // Demonstrates: String operations, Character manipulation, Text processing
    
    DECLARE choice : INTEGER
    DECLARE text : STRING
    
    OUTPUT "=== String Utilities ==="
    OUTPUT "1. Basic string operations"
    OUTPUT "2. String analysis"
    OUTPUT "3. String transformation"
    OUTPUT "4. String validation"
    OUTPUT "5. Text formatting"
    OUTPUT "Enter your choice (1-5): "
    INPUT choice
    
    CASE OF choice
        1 : CALL BasicStringOps()
        2 : CALL StringAnalysis()
        3 : CALL StringTransformation()
        4 : CALL StringValidation()
        5 : CALL TextFormatting()
        OTHERWISE : OUTPUT "Invalid choice! Using basic operations."
                   CALL BasicStringOps()
    END CASE
    
    OUTPUT "String utilities demonstration complete!"
END PROGRAM

PROCEDURE BasicStringOps()
    // Demonstrate basic string operations
    DECLARE str1, str2 : STRING
    DECLARE result : STRING
    
    OUTPUT ""
    OUTPUT "=== Basic String Operations ==="
    
    OUTPUT "Enter first string: "
    INPUT str1
    OUTPUT "Enter second string: "
    INPUT str2
    
    OUTPUT "String 1: '" + str1 + "'"
    OUTPUT "String 2: '" + str2 + "'"
    OUTPUT "Length of string 1: " + LENGTH(str1)
    OUTPUT "Length of string 2: " + LENGTH(str2)
    
    // Concatenation
    result ← CONCATENATE(str1, str2)
    OUTPUT "Concatenation: '" + result + "'"
    
    // Substring operations
    IF LENGTH(str1) >= 3 THEN
        OUTPUT "First 3 characters of string 1: '" + SUBSTRING(str1, 1, 3) + "'"
        OUTPUT "Last 3 characters of string 1: '" + SUBSTRING(str1, LENGTH(str1) - 2, LENGTH(str1)) + "'"
    END IF
    
    // Character access
    IF LENGTH(str1) > 0 THEN
        OUTPUT "First character of string 1: '" + CHAR_AT(str1, 1) + "'"
        OUTPUT "Last character of string 1: '" + CHAR_AT(str1, LENGTH(str1)) + "'"
    END IF
    
    // Comparison
    OUTPUT "Strings are equal: " + STRING_EQUAL(str1, str2)
    OUTPUT "String 1 contains string 2: " + CONTAINS(str1, str2)
    OUTPUT "String 2 contains string 1: " + CONTAINS(str2, str1)
END PROCEDURE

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

FUNCTION CONCATENATE(str1 : STRING, str2 : STRING) RETURNS STRING
    // Concatenate two strings
    RETURN str1 + str2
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

FUNCTION CHAR_AT(str : STRING, pos : INTEGER) RETURNS STRING
    // Get character at specific position
    // This is a simplified version - in real implementation would access character directly
    IF pos < 1 OR pos > LENGTH(str) THEN
        RETURN ""
    ELSE
        RETURN SUBSTRING(str, pos, pos)
    END IF
END FUNCTION

FUNCTION STRING_EQUAL(str1 : STRING, str2 : STRING) RETURNS BOOLEAN
    // Check if two strings are equal
    DECLARE len1, len2 : INTEGER
    DECLARE i : INTEGER
    
    len1 ← LENGTH(str1)
    len2 ← LENGTH(str2)
    
    IF len1 ≠ len2 THEN
        RETURN FALSE
    END IF
    
    FOR i ← 1 TO len1
        IF CHAR_AT(str1, i) ≠ CHAR_AT(str2, i) THEN
            RETURN FALSE
        END IF
    NEXT i
    
    RETURN TRUE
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

PROCEDURE StringAnalysis()
    // Analyze string characteristics
    DECLARE text : STRING
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    OUTPUT ""
    OUTPUT "=== String Analysis ==="
    
    OUTPUT "Enter text to analyze: "
    INPUT text
    
    OUTPUT "Text: '" + text + "'"
    OUTPUT "Length: " + LENGTH(text) + " characters"
    
    // Character count analysis
    DECLARE letters, digits, spaces, others : INTEGER
    DECLARE vowels, consonants : INTEGER
    
    letters ← 0
    digits ← 0
    spaces ← 0
    others ← 0
    vowels ← 0
    consonants ← 0
    
    FOR i ← 1 TO LENGTH(text)
        char ← CHAR_AT(text, i)
        
        IF IS_LETTER(char) THEN
            letters ← letters + 1
            IF IS_VOWEL(char) THEN
                vowels ← vowels + 1
            ELSE
                consonants ← consonants + 1
            END IF
        ELSE IF IS_DIGIT(char) THEN
            digits ← digits + 1
        ELSE IF char = " " THEN
            spaces ← spaces + 1
        ELSE
            others ← others + 1
        END IF
    NEXT i
    
    OUTPUT "Character Analysis:"
    OUTPUT "Letters: " + letters + " (vowels: " + vowels + ", consonants: " + consonants + ")"
    OUTPUT "Digits: " + digits
    OUTPUT "Spaces: " + spaces
    OUTPUT "Other characters: " + others
    
    // Word count
    DECLARE words : INTEGER
    words ← COUNT_WORDS(text)
    OUTPUT "Words: " + words
    
    // Palindrome check
    OUTPUT "Is palindrome: " + IS_PALINDROME(text)
    
    // Case analysis
    DECLARE upper, lower : INTEGER
    upper ← 0
    lower ← 0
    
    FOR i ← 1 TO LENGTH(text)
        char ← CHAR_AT(text, i)
        IF IS_LETTER(char) THEN
            IF IS_UPPERCASE(char) THEN
                upper ← upper + 1
            ELSE
                lower ← lower + 1
            END IF
        END IF
    NEXT i
    
    OUTPUT "Case Analysis:"
    OUTPUT "Uppercase letters: " + upper
    OUTPUT "Lowercase letters: " + lower
END PROCEDURE

FUNCTION IS_LETTER(char : STRING) RETURNS BOOLEAN
    // Check if character is a letter
    RETURN (char >= "A" AND char <= "Z") OR (char >= "a" AND char <= "z")
END FUNCTION

FUNCTION IS_DIGIT(char : STRING) RETURNS BOOLEAN
    // Check if character is a digit
    RETURN char >= "0" AND char <= "9"
END FUNCTION

FUNCTION IS_VOWEL(char : STRING) RETURNS BOOLEAN
    // Check if character is a vowel
    RETURN char = "A" OR char = "E" OR char = "I" OR char = "O" OR char = "U" OR
           char = "a" OR char = "e" OR char = "i" OR char = "o" OR char = "u"
END FUNCTION

FUNCTION IS_UPPERCASE(char : STRING) RETURNS BOOLEAN
    // Check if character is uppercase
    RETURN char >= "A" AND char <= "Z"
END FUNCTION

FUNCTION COUNT_WORDS(text : STRING) RETURNS INTEGER
    // Count words in text
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE inWord : BOOLEAN
    
    count ← 0
    inWord ← FALSE
    
    FOR i ← 1 TO LENGTH(text)
        IF CHAR_AT(text, i) = " " THEN
            inWord ← FALSE
        ELSE IF NOT inWord THEN
            count ← count + 1
            inWord ← TRUE
        END IF
    NEXT i
    
    RETURN count
END FUNCTION

FUNCTION IS_PALINDROME(text : STRING) RETURNS BOOLEAN
    // Check if text is a palindrome
    DECLARE len : INTEGER
    DECLARE i : INTEGER
    
    len ← LENGTH(text)
    
    FOR i ← 1 TO len/2
        IF CHAR_AT(text, i) ≠ CHAR_AT(text, len - i + 1) THEN
            RETURN FALSE
        END IF
    NEXT i
    
    RETURN TRUE
END FUNCTION

PROCEDURE StringTransformation()
    // Demonstrate string transformations
    DECLARE text : STRING
    
    OUTPUT ""
    OUTPUT "=== String Transformation ==="
    
    OUTPUT "Enter text to transform: "
    INPUT text
    
    OUTPUT "Original: '" + text + "'"
    OUTPUT "Uppercase: '" + TO_UPPERCASE(text) + "'"
    OUTPUT "Lowercase: '" + TO_LOWERCASE(text) + "'"
    OUTPUT "Reversed: '" + REVERSE_STRING(text) + "'"
    OUTPUT "Capitalized: '" + CAPITALIZE(text) + "'"
    
    // Remove spaces
    OUTPUT "No spaces: '" + REMOVE_SPACES(text) + "'"
    
    // Replace characters
    DECLARE oldChar, newChar : STRING
    OUTPUT "Enter character to replace: "
    INPUT oldChar
    OUTPUT "Enter replacement character: "
    INPUT newChar
    
    OUTPUT "Replaced: '" + REPLACE_CHAR(text, oldChar, newChar) + "'"
END PROCEDURE

FUNCTION TO_UPPERCASE(str : STRING) RETURNS STRING
    // Convert string to uppercase
    DECLARE result : STRING
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    result ← ""
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char >= "a" AND char <= "z" THEN
            result ← result + CHR(ASC(char) - 32)
        ELSE
            result ← result + char
        END IF
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION TO_LOWERCASE(str : STRING) RETURNS STRING
    // Convert string to lowercase
    DECLARE result : STRING
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    result ← ""
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char >= "A" AND char <= "Z" THEN
            result ← result + CHR(ASC(char) + 32)
        ELSE
            result ← result + char
        END IF
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION REVERSE_STRING(str : STRING) RETURNS STRING
    // Reverse a string
    DECLARE result : STRING
    DECLARE i : INTEGER
    
    result ← ""
    
    FOR i ← LENGTH(str) TO 1 STEP -1
        result ← result + CHAR_AT(str, i)
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION CAPITALIZE(str : STRING) RETURNS STRING
    // Capitalize first letter of each word
    DECLARE result : STRING
    DECLARE i : INTEGER
    DECLARE char : STRING
    DECLARE capitalizeNext : BOOLEAN
    
    result ← ""
    capitalizeNext ← TRUE
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        
        IF char = " " THEN
            capitalizeNext ← TRUE
            result ← result + char
        ELSE IF capitalizeNext AND IS_LETTER(char) THEN
            result ← result + TO_UPPERCASE(char)
            capitalizeNext ← FALSE
        ELSE
            result ← result + TO_LOWERCASE(char)
        END IF
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION REMOVE_SPACES(str : STRING) RETURNS STRING
    // Remove all spaces from string
    DECLARE result : STRING
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    result ← ""
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char ≠ " " THEN
            result ← result + char
        END IF
    NEXT i
    
    RETURN result
END FUNCTION

FUNCTION REPLACE_CHAR(str : STRING, oldChar : STRING, newChar : STRING) RETURNS STRING
    // Replace all occurrences of oldChar with newChar
    DECLARE result : STRING
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    result ← ""
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char = oldChar THEN
            result ← result + newChar
        ELSE
            result ← result + char
        END IF
    NEXT i
    
    RETURN result
END FUNCTION

PROCEDURE StringValidation()
    // Demonstrate string validation
    DECLARE text : STRING
    
    OUTPUT ""
    OUTPUT "=== String Validation ==="
    
    OUTPUT "Enter text to validate: "
    INPUT text
    
    OUTPUT "Text: '" + text + "'"
    OUTPUT "Is empty: " + IS_EMPTY(text)
    OUTPUT "Is numeric: " + IS_NUMERIC(text)
    OUTPUT "Is alphabetic: " + IS_ALPHABETIC(text)
    OUTPUT "Is alphanumeric: " + IS_ALPHANUMERIC(text)
    OUTPUT "Starts with letter: " + STARTS_WITH_LETTER(text)
    OUTPUT "Ends with letter: " + ENDS_WITH_LETTER(text)
    OUTPUT "Has balanced parentheses: " + HAS_BALANCED_PARENTHESES(text)
END PROCEDURE

FUNCTION IS_EMPTY(str : STRING) RETURNS BOOLEAN
    // Check if string is empty
    RETURN LENGTH(str) = 0
END FUNCTION

FUNCTION IS_NUMERIC(str : STRING) RETURNS BOOLEAN
    // Check if string contains only digits
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    IF IS_EMPTY(str) THEN
        RETURN FALSE
    END IF
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF NOT IS_DIGIT(char) AND char ≠ "." AND char ≠ "-" THEN
            RETURN FALSE
        END IF
    NEXT i
    
    RETURN TRUE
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

FUNCTION STARTS_WITH_LETTER(str : STRING) RETURNS BOOLEAN
    // Check if string starts with a letter
    IF IS_EMPTY(str) THEN
        RETURN FALSE
    ELSE
        RETURN IS_LETTER(CHAR_AT(str, 1))
    END IF
END FUNCTION

FUNCTION ENDS_WITH_LETTER(str : STRING) RETURNS BOOLEAN
    // Check if string ends with a letter
    DECLARE len : INTEGER
    len ← LENGTH(str)
    
    IF len = 0 THEN
        RETURN FALSE
    ELSE
        RETURN IS_LETTER(CHAR_AT(str, len))
    END IF
END FUNCTION

FUNCTION HAS_BALANCED_PARENTHESES(str : STRING) RETURNS BOOLEAN
    // Check if string has balanced parentheses
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE char : STRING
    
    count ← 0
    
    FOR i ← 1 TO LENGTH(str)
        char ← CHAR_AT(str, i)
        IF char = "(" THEN
            count ← count + 1
        ELSE IF char = ")" THEN
            count ← count - 1
            IF count < 0 THEN
                RETURN FALSE
            END IF
        END IF
    NEXT i
    
    RETURN count = 0
END FUNCTION

PROCEDURE TextFormatting()
    // Demonstrate text formatting
    DECLARE text : STRING
    DECLARE width : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Text Formatting ==="
    
    OUTPUT "Enter text to format: "
    INPUT text
    OUTPUT "Enter line width: "
    INPUT width
    
    IF width < 10 THEN
        width ← 40
        OUTPUT "Using default width of 40"
    END IF
    
    OUTPUT "Original text:"
    OUTPUT "'" + text + "'"
    OUTPUT ""
    
    OUTPUT "Word-wrapped text:"
    CALL WORD_WRAP(text, width)
    OUTPUT ""
    
    OUTPUT "Centered text:"
    CALL CENTER_TEXT(text, width)
    OUTPUT ""
    
    OUTPUT "Right-aligned text:"
    CALL RIGHT_ALIGN_TEXT(text, width)
END PROCEDURE

PROCEDURE WORD_WRAP(text : STRING, width : INTEGER)
    // Word-wrap text to specified width
    DECLARE words : ARRAY[1:100] OF STRING
    DECLARE wordCount : INTEGER
    DECLARE currentLine : STRING
    DECLARE i : INTEGER
    
    // Split text into words
    wordCount ← SPLIT_INTO_WORDS(text, words)
    currentLine ← ""
    
    FOR i ← 1 TO wordCount
        IF LENGTH(currentLine + " " + words[i]) <= width THEN
            IF currentLine = "" THEN
                currentLine ← words[i]
            ELSE
                currentLine ← currentLine + " " + words[i]
            END IF
        ELSE
            OUTPUT "'" + currentLine + "'"
            currentLine ← words[i]
        END IF
    NEXT i
    
    IF currentLine ≠ "" THEN
        OUTPUT "'" + currentLine + "'"
    END IF
END PROCEDURE

FUNCTION SPLIT_INTO_WORDS(text : STRING, words : ARRAY[1:100] OF STRING) RETURNS INTEGER
    // Split text into words array
    DECLARE count : INTEGER
    DECLARE i : INTEGER
    DECLARE currentWord : STRING
    DECLARE char : STRING
    
    count ← 0
    currentWord ← ""
    
    FOR i ← 1 TO LENGTH(text)
        char ← CHAR_AT(text, i)
        
        IF char = " " THEN
            IF currentWord ≠ "" THEN
                count ← count + 1
                words[count] ← currentWord
                currentWord ← ""
            END IF
        ELSE
            currentWord ← currentWord + char
        END IF
    NEXT i
    
    IF currentWord ≠ "" THEN
        count ← count + 1
        words[count] ← currentWord
    END IF
    
    RETURN count
END FUNCTION

PROCEDURE CENTER_TEXT(text : STRING, width : INTEGER)
    // Center text within specified width
    DECLARE padding : INTEGER
    DECLARE i : INTEGER
    
    padding ← (width - LENGTH(text)) / 2
    
    FOR i ← 1 TO padding
        OUTPUT " "
    NEXT i
    
    OUTPUT "'" + text + "'"
END PROCEDURE

PROCEDURE RIGHT_ALIGN_TEXT(text : STRING, width : INTEGER)
    // Right-align text within specified width
    DECLARE padding : INTEGER
    DECLARE i : INTEGER
    
    padding ← width - LENGTH(text)
    
    FOR i ← 1 TO padding
        OUTPUT " "
    NEXT i
    
    OUTPUT "'" + text + "'"
END PROCEDURE

/*
Expected Output:
=== String Utilities ===
1. Basic string operations
2. String analysis
3. String transformation
4. String validation
5. Text formatting
Enter your choice (1-5): 1

=== Basic String Operations ===
Enter first string: Hello
Enter second string: World
String 1: 'Hello'
String 2: 'World'
Length of string 1: 5
Length of string 2: 5
Concatenation: 'HelloWorld'
First 3 characters of string 1: 'Hel'
Last 3 characters of string 1: 'llo'
First character of string 1: 'H'
Last character of string 1: 'o'
Strings are equal: FALSE
String 1 contains string 2: FALSE
String 2 contains string 1: FALSE

String utilities demonstration complete!

Complexity Analysis:
- Time Complexity: O(n) for most string operations
- Space Complexity: O(n) - creates new strings for operations
- String Manipulation: Comprehensive set of text processing functions
*/ 
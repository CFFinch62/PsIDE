// Tutorial 11: Advanced String Functions
// Learn about the powerful string manipulation functions in PsIDE

// This tutorial covers the Cambridge 9618 specification functions:
// MID, LCASE, UCASE, LENGTH
// Plus educational extensions: VAL, STR

PRINT "=== Advanced String Functions Tutorial ==="
PRINT ""

// 1. MID function - Extract substrings
PRINT "1. MID Function - Extract Substrings"
PRINT "===================================="

DECLARE text, substring : STRING
text ← "Programming"

// MID(string, start_position, length)
// Note: Positions start at 1 (not 0)
substring ← MID(text, 1, 4)
PRINT "MID(\"Programming\", 1, 4) = " + substring

substring ← MID(text, 5, 3)
PRINT "MID(\"Programming\", 5, 3) = " + substring

substring ← MID(text, 8, 4)
PRINT "MID(\"Programming\", 8, 4) = " + substring

PRINT ""

// 2. LCASE and UCASE functions
PRINT "2. Case Conversion Functions"
PRINT "============================"

DECLARE original, lower, upper : STRING
original ← "Hello World"

lower ← LCASE(original)
upper ← UCASE(original)

PRINT "Original: " + original
PRINT "Lowercase: " + lower
PRINT "Uppercase: " + upper

// Single character conversion
PRINT "LCASE(\"A\") = " + LCASE("A")
PRINT "UCASE(\"z\") = " + UCASE("z")

PRINT ""

// 3. LENGTH function (already covered in tutorial 8)
PRINT "3. LENGTH Function Review"
PRINT "========================"

DECLARE message : STRING
message ← "Cambridge 9618"
PRINT "Message: " + message
PRINT "Length: " + LENGTH(message)

PRINT ""

// 4. VAL function - Convert string to number
PRINT "4. VAL Function - String to Number Conversion"
PRINT "=============================================="

DECLARE num_string : STRING
DECLARE int_result : INTEGER
DECLARE real_result : REAL

// Convert integer strings
num_string ← "123"
int_result ← VAL(num_string)
PRINT "VAL(\"123\") = " + int_result
PRINT "Type test: " + int_result + " + 1 = " + (int_result + 1)

// Convert real number strings
num_string ← "3.14159"
real_result ← VAL(num_string)
PRINT "VAL(\"3.14159\") = " + real_result
PRINT "Type test: " + real_result + " * 2 = " + (real_result * 2)

// Scientific notation
PRINT "VAL(\"1.5e2\") = " + VAL("1.5e2")

PRINT ""

// 5. STR function - Convert number to string
PRINT "5. STR Function - Number to String Conversion"
PRINT "=============================================="

DECLARE number : INTEGER
DECLARE decimal : REAL
DECLARE result_string : STRING

number ← 42
result_string ← STR(number)
PRINT "STR(42) = \"" + result_string + "\""

decimal ← 2.71828
result_string ← STR(decimal)
PRINT "STR(2.71828) = \"" + result_string + "\""

// Useful for concatenation
PRINT "Concatenation: \"The answer is \" + STR(42) = \"" + ("The answer is " + STR(42)) + "\""

PRINT ""

// 6. Practical Examples
PRINT "6. Practical Examples"
PRINT "===================="

// Example 1: Name formatting
DECLARE first_name, last_name, formatted_name : STRING
first_name ← "john"
last_name ← "SMITH"

// Convert to proper case: First letter uppercase, rest lowercase
formatted_name ← UCASE(MID(first_name, 1, 1)) + LCASE(MID(first_name, 2, LENGTH(first_name)-1)) + " " + UCASE(MID(last_name, 1, 1)) + LCASE(MID(last_name, 2, LENGTH(last_name)-1))

PRINT "Name formatting example:"
PRINT "Input: \"" + first_name + "\", \"" + last_name + "\""
PRINT "Output: \"" + formatted_name + "\""

PRINT ""

// Example 2: Data validation and parsing
DECLARE user_input, clean_input : STRING
DECLARE age : INTEGER

user_input ← "  25  "  // Simulated user input with spaces
clean_input ← MID(user_input, 3, 2)  // Extract the number part
age ← VAL(clean_input)

PRINT "Data parsing example:"
PRINT "Raw input: \"" + user_input + "\""
PRINT "Cleaned: \"" + clean_input + "\""
PRINT "Parsed age: " + age
PRINT "Validation: Age in 10 years will be " + (age + 10)

PRINT ""

// Example 3: Text analysis
DECLARE sentence : STRING
DECLARE word_count, char_count, i : INTEGER
DECLARE current_char : STRING

sentence ← "Hello World Programming"
word_count ← 1  // Start with 1 word
char_count ← LENGTH(sentence)

// Count words by counting spaces
FOR i ← 1 TO char_count
    current_char ← MID(sentence, i, 1)
    IF current_char = " " THEN
        word_count ← word_count + 1
    ENDIF
NEXT i

PRINT "Text analysis example:"
PRINT "Sentence: \"" + sentence + "\""
PRINT "Character count: " + char_count
PRINT "Word count: " + word_count
PRINT "Average word length: " + ((char_count - (word_count - 1)) / word_count)

PRINT ""

// Example 4: Creating a simple cipher
DECLARE plain_text, cipher_text : STRING
DECLARE shift : INTEGER

plain_text ← "HELLO"
shift ← 3
cipher_text ← ""

PRINT "Simple Caesar cipher example:"
PRINT "Original: " + plain_text

// This is a simplified example - a full implementation would handle the alphabet properly
FOR i ← 1 TO LENGTH(plain_text)
    current_char ← MID(plain_text, i, 1)
    // For demonstration, just show the concept
    cipher_text ← cipher_text + current_char + STR(shift)
NEXT i

PRINT "Cipher concept: " + cipher_text
PRINT "(Note: This is a simplified demonstration)"

PRINT ""
PRINT "=== Summary ==="
PRINT "Cambridge 9618 Functions:"
PRINT "- LENGTH(string) - Get string length"
PRINT "- MID(string, start, length) - Extract substring"
PRINT "- LCASE(string) - Convert to lowercase"
PRINT "- UCASE(string) - Convert to uppercase"
PRINT ""
PRINT "Educational Extensions:"
PRINT "- VAL(string) - Convert string to number"
PRINT "- STR(number) - Convert number to string"
PRINT ""
PRINT "These functions make text processing much more powerful!"

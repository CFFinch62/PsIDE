// Tutorial 8: String Manipulation
// Learn how to work with text and strings

// Strings are sequences of characters - letters, numbers, symbols
// They're very useful for handling text in programs

DECLARE message, name, surname, full_name : STRING
DECLARE age : INTEGER
DECLARE letter : CHAR

// Basic string operations
message ← "Hello, World!"
PRINT "Original message: " + message

// String concatenation (joining strings together)
name ← "John"
surname ← "Smith"
full_name ← name + " " + surname
PRINT "Full name: " + full_name

// Mixing strings and numbers
age ← 25
PRINT name + " is " + age + " years old."

// Working with individual characters
letter ← 'A'
PRINT "The letter is: " + letter

// String input and manipulation
PRINT ""
PRINT "Enter your first name:"
INPUT name
PRINT "Enter your last name:"
INPUT surname

// Create different formats
PRINT "Formal: " + surname + ", " + name
PRINT "Casual: " + name + " " + surname
PRINT "Initials: " + name[1] + "." + surname[1] + "."  // First character of each

// String comparison
DECLARE password, user_input : STRING
password ← "secret123"

PRINT ""
PRINT "Enter the password:"
INPUT user_input

IF user_input = password THEN
    PRINT "Access granted!"
ELSE
    PRINT "Access denied!"
ENDIF

// Case sensitivity matters!
DECLARE word1, word2 : STRING
word1 ← "Hello"
word2 ← "hello"

IF word1 = word2 THEN
    PRINT "The words are the same"
ELSE
    PRINT "The words are different (case matters!)"
ENDIF

// Working with string length and characters
DECLARE text : STRING
DECLARE i : INTEGER

text ← "Programming"
PRINT ""
PRINT "The word '" + text + "' has characters:"

// Display each character using actual string length
FOR i ← 1 TO LENGTH(text)  // Use LENGTH to get actual length
    PRINT "Position " + i + ": " + text[i]
NEXT i

// Simple text analysis
DECLARE sentence : STRING
DECLARE char_count, space_count : INTEGER

PRINT ""
PRINT "Enter a sentence:"
INPUT sentence

char_count ← 0
space_count ← 0

// Count characters and spaces
FOR i ← 1 TO LENGTH(sentence)  // Use actual string length
    IF sentence[i] = ' ' THEN
        space_count ← space_count + 1
    ENDIF
    char_count ← char_count + 1  // Count all characters
NEXT i

PRINT "Character count: " + char_count
PRINT "Space count: " + space_count
PRINT "Estimated word count: " + (space_count + 1)

// String building with loops
DECLARE pattern : STRING
DECLARE star_count : INTEGER

PRINT ""
PRINT "How many stars do you want?"
INPUT star_count

pattern ← ""  // Start with empty string
FOR i ← 1 TO star_count
    pattern ← pattern + "*"
NEXT i

PRINT "Your pattern: " + pattern

// Creating a simple cipher (Caesar cipher)
DECLARE original_text, encoded_text : STRING
DECLARE current_char : CHAR

PRINT ""
PRINT "Enter text to encode (simple cipher):"
INPUT original_text

encoded_text ← ""
// This is a simplified example - in real implementation you'd handle ASCII values
PRINT "Original: " + original_text
PRINT "Note: This is a demonstration of string manipulation concepts"

// Palindrome checker
DECLARE test_word : STRING
DECLARE is_palindrome : BOOLEAN
DECLARE word_length, left, right : INTEGER

PRINT ""
PRINT "Enter a word to check if it's a palindrome:"
INPUT test_word

// Simple palindrome check using actual word length
word_length ← LENGTH(test_word)  // Get actual length of the word
is_palindrome ← TRUE

FOR i ← 1 TO word_length DIV 2
    IF test_word[i] <> test_word[word_length - i + 1] THEN
        is_palindrome ← FALSE
    ENDIF
NEXT i

IF is_palindrome THEN
    PRINT test_word + " is a palindrome!"
ELSE
    PRINT test_word + " is not a palindrome."
ENDIF

// Text formatting examples
DECLARE title : STRING
title ← "welcome to programming"

PRINT ""
PRINT "Original title: " + title
PRINT "Title case would be: Welcome To Programming"
PRINT "Upper case would be: WELCOME TO PROGRAMMING"
PRINT "Note: Case conversion would require special functions"

// String tips and best practices:
// 1. Always use quotes for string literals
// 2. Remember that string comparison is case-sensitive
// 3. Empty strings are represented as ""
// 4. Be careful with string indices - they usually start at 1
// 5. String concatenation with + is very useful
// 6. Plan for different string lengths in your programs

PRINT ""
PRINT "String manipulation is powerful for text processing!"
PRINT "Practice with different text operations to master strings." 
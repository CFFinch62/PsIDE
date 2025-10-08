// Test file to verify PRINT statements work with INPUT statements
// This should show PRINT output before prompting for input

DECLARE name : STRING
DECLARE age : INTEGER

PRINT "Welcome to the test program!"
PRINT "This message should appear before the input prompt."
PRINT ""
PRINT "What is your name?"
INPUT name

PRINT "Hello, " + name + "!"
PRINT "How old are you?"
INPUT age

PRINT ""
PRINT "Nice to meet you, " + name + "!"
PRINT "You are " + age + " years old."
PRINT "Test completed successfully!"

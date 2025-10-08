// Test file to verify STOP button works with interactive INPUT
// This can be stopped while waiting for input

DECLARE name : STRING
DECLARE count : INTEGER

count ← 1

PRINT "Interactive test - can be stopped while waiting for input"
PRINT ""

WHILE count <= 10 DO
    PRINT "Iteration " + count
    PRINT "Enter your name (or use STOP button to interrupt):"
    INPUT name
    
    PRINT "Hello, " + name + "!"
    PRINT ""
    
    count ← count + 1
ENDWHILE

PRINT "Interactive test completed!"

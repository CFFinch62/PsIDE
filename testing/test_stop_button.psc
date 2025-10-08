// Test file to verify STOP button functionality
// This creates a long-running loop that can be stopped

DECLARE counter : INTEGER
counter ← 1

PRINT "Starting long-running loop..."
PRINT "Use the STOP button to interrupt execution"
PRINT ""

// This loop will run for a long time - perfect for testing STOP button
WHILE counter <= 1000000 DO
    IF counter MOD 10000 = 0 THEN
        PRINT "Counter: " + counter
    ENDIF
    counter ← counter + 1
ENDWHILE

PRINT "Loop completed!"

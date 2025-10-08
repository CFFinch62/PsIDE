// Test FUNCTION and PROCEDURE keywords
FUNCTION Add(a, b) RETURNS INTEGER
    RETURN a + b
ENDFUNCTION

PROCEDURE PrintMessage(msg)
    OUTPUT "Message: ", msg
ENDPROCEDURE

DEF Multiply(x, y) DO
    RETURN x * y
ENDEF

// Test the functions
OUTPUT "Testing functions:"
OUTPUT "Add(5, 3) =", Add(5, 3)
PrintMessage("Hello World")
OUTPUT "Multiply(4, 6) =", Multiply(4, 6)

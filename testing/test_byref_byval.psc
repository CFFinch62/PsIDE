// Test BYREF and BYVAL parameter passing
PROCEDURE TestByVal(BYVAL x)
    x ← x + 10
    OUTPUT "Inside TestByVal, x =", x
ENDPROCEDURE

PROCEDURE TestByRef(BYREF y)
    y ← y + 10
    OUTPUT "Inside TestByRef, y =", y
ENDPROCEDURE

// Test the procedures
DECLARE num : INTEGER
num ← 5

OUTPUT "Original num =", num

TestByVal(num)
OUTPUT "After TestByVal, num =", num

TestByRef(num)
OUTPUT "After TestByRef, num =", num

// Comprehensive test of all PsIDE fixes
OUTPUT "=== Testing PsIDE Fixes ==="

// Test 1: OUTPUT keyword (High Priority Fix)
OUTPUT "1. OUTPUT keyword test - this should work!"

// Test 2: DIV and REM operators (High Priority Fix)
OUTPUT "2. Math operators:"
OUTPUT "15 DIV 4 =", 15 DIV 4
OUTPUT "15 REM 4 =", 15 REM 4
OUTPUT "15 MOD 4 =", 15 MOD 4

// Test 3: FUNCTION and PROCEDURE keywords (High Priority Fix)
FUNCTION Square(x) RETURNS INTEGER
    RETURN x * x
ENDFUNCTION

PROCEDURE Greet(name)
    OUTPUT "Hello,", name
ENDPROCEDURE

OUTPUT "3. Function/Procedure test:"
OUTPUT "Square(7) =", Square(7)
Greet("World")

// Test 4: CONSTANT keyword (Medium Priority Fix)
CONSTANT PI = 3.14159
CONSTANT MESSAGE = "Constants work!"
OUTPUT "4. Constants test:"
OUTPUT "PI =", PI
OUTPUT MESSAGE

// Test 5: CHAR and DATE types (Medium Priority Fix)
DECLARE initial : CHAR
DECLARE today : DATE
initial ← "A"
today ← "06/14/2025"
OUTPUT "5. New data types:"
OUTPUT "Initial:", initial
OUTPUT "Today:", today

// Test 6: BYREF/BYVAL (Medium Priority Fix)
PROCEDURE TestParams(BYVAL a, BYREF b)
    a ← a + 1
    b ← b + 1
    OUTPUT "Inside procedure: a =", a, "b =", b
ENDPROCEDURE

DECLARE val1 : INTEGER
DECLARE val2 : INTEGER
val1 ← 10
val2 ← 20
OUTPUT "6. Parameter passing test:"
OUTPUT "Before: val1 =", val1, "val2 =", val2
TestParams(val1, val2)
OUTPUT "After: val1 =", val1, "val2 =", val2

OUTPUT "=== All tests completed! ==="

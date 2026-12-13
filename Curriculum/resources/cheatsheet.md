# Pseudocode Syntax Reference - Cambridge 9618

## Overview
This cheatsheet provides a quick reference for pseudocode syntax following Cambridge 9618 specifications used in the PsIDE curriculum.

## Basic Structure

### Program Structure
```
PROGRAM ProgramName
    // Variable declarations
    // Main algorithm
END PROGRAM
```

### Comments
```
// Single line comment
/* Multi-line comment */
```

## Variables and Data Types

### Variable Declaration
```
DECLARE variableName : dataType
```

### Common Data Types
- `INTEGER` - Whole numbers
- `REAL` - Decimal numbers  
- `STRING` - Text
- `BOOLEAN` - True/False
- `CHAR` - Single character
- `ARRAY` - Collections

### Variable Assignment
```
variableName ← value
```

## Input and Output

### Input
```
INPUT variableName
```

### Output
```
OUTPUT "message"
OUTPUT variableName
```

## Control Structures

### If Statements
```
IF condition THEN
    // statements
END IF
```

### If-Else Statements
```
IF condition THEN
    // statements
ELSE
    // statements
END IF
```

### If-Else If-Else
```
IF condition1 THEN
    // statements
ELSE IF condition2 THEN
    // statements
ELSE
    // statements
END IF
```

### Case/Switch Statements
```
CASE OF variableName
    value1 : // statements
    value2 : // statements
    OTHERWISE : // statements
END CASE
```

## Loops

### For Loops
```
FOR counter ← start TO end STEP increment
    // statements
NEXT counter
```

### While Loops
```
WHILE condition
    // statements
END WHILE
```

### Repeat-Until Loops
```
REPEAT
    // statements
UNTIL condition
```

## Arrays

### Array Declaration
```
DECLARE arrayName : ARRAY[1:size] OF dataType
```

### Array Access
```
arrayName[index]
```

### Array Assignment
```
arrayName[index] ← value
```

## Functions and Procedures

### Function Definition
```
FUNCTION functionName(parameter1, parameter2) RETURNS dataType
    // statements
    RETURN value
END FUNCTION
```

### Procedure Definition
```
PROCEDURE procedureName(parameter1, parameter2)
    // statements
END PROCEDURE
```

### Function/Procedure Call
```
result ← functionName(arg1, arg2)
CALL procedureName(arg1, arg2)
```

## String Operations

### String Length
```
LENGTH(stringVariable)
```

### String Concatenation
```
string1 + string2
```

### String Substring
```
SUBSTRING(stringVariable, start, length)
```

## Mathematical Operations

### Basic Operators
- `+` Addition
- `-` Subtraction  
- `*` Multiplication
- `/` Division
- `MOD` Modulo (remainder)
- `DIV` Integer division
- `^` Exponentiation

### Mathematical Functions
```
ROUND(number)
FLOOR(number)
CEILING(number)
RANDOM(min, max)
```

## Logical Operators

### Comparison Operators
- `=` Equal to
- `≠` Not equal to
- `<` Less than
- `>` Greater than
- `≤` Less than or equal to
- `≥` Greater than or equal to

### Logical Operators
- `AND` Logical AND
- `OR` Logical OR
- `NOT` Logical NOT

## File Operations

### File Reading
```
OPENFILE filename FOR READ
READFILE filename, variableName
CLOSEFILE filename
```

### File Writing
```
OPENFILE filename FOR WRITE
WRITEFILE filename, data
CLOSEFILE filename
```

## Common Patterns

### Input Validation
```
REPEAT
    INPUT userInput
UNTIL userInput > 0
```

### Array Traversal
```
FOR index ← 1 TO LENGTH(arrayName)
    // Process arrayName[index]
NEXT index
```

### Finding Maximum/Minimum
```
maxValue ← arrayName[1]
FOR index ← 2 TO LENGTH(arrayName)
    IF arrayName[index] > maxValue THEN
        maxValue ← arrayName[index]
    END IF
NEXT index
```

### Linear Search
```
found ← FALSE
FOR index ← 1 TO LENGTH(arrayName)
    IF arrayName[index] = searchValue THEN
        found ← TRUE
        position ← index
    END IF
NEXT index
```

## Best Practices

1. **Use meaningful variable names**
2. **Indent code blocks consistently**
3. **Add comments for complex logic**
4. **Validate inputs when appropriate**
5. **Use appropriate data types**
6. **Keep functions and procedures focused**
7. **Test algorithms with different inputs**

## Common Mistakes to Avoid

1. **Forgetting END statements** (IF, WHILE, FOR, etc.)
2. **Using = instead of ← for assignment**
3. **Array index out of bounds**
4. **Infinite loops**
5. **Not initializing variables**
6. **Incorrect logical operator usage**

---

© 2025 Chuck Finch - Fragillidae Software 
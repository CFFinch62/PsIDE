PROGRAM MenuSystem
    // Interactive menu system with multiple options
    // Demonstrates: Case statements, Program flow, User interface
    
    DECLARE choice : INTEGER
    DECLARE continue : BOOLEAN
    DECLARE name : STRING
    DECLARE age : INTEGER
    DECLARE temperature : REAL
    
    continue ← TRUE
    
    WHILE continue
        // Display main menu
        OUTPUT ""
        OUTPUT "=== Main Menu ==="
        OUTPUT "1. Personal Information"
        OUTPUT "2. Temperature Converter"
        OUTPUT "3. Simple Math Quiz"
        OUTPUT "4. Display Help"
        OUTPUT "5. Exit"
        OUTPUT "Enter your choice (1-5): "
        INPUT choice
        
        // Process menu choice
        CASE OF choice
            1 : CALL PersonalInfo()
            2 : CALL TemperatureConverter()
            3 : CALL MathQuiz()
            4 : CALL DisplayHelp()
            5 : continue ← FALSE
            OTHERWISE : OUTPUT "Invalid choice! Please enter 1-5."
        END CASE
    END WHILE
    
    OUTPUT "Thank you for using the Menu System!"
END PROGRAM

PROCEDURE PersonalInfo()
    // Get and display personal information
    DECLARE name : STRING
    DECLARE age : INTEGER
    
    OUTPUT ""
    OUTPUT "=== Personal Information ==="
    OUTPUT "Enter your name: "
    INPUT name
    OUTPUT "Enter your age: "
    INPUT age
    
    IF age < 0 THEN
        OUTPUT "Invalid age entered!"
    ELSE
        OUTPUT "Hello " + name + "!"
        OUTPUT "You are " + age + " years old."
        
        IF age < 18 THEN
            OUTPUT "You are a minor."
        ELSE IF age < 65 THEN
            OUTPUT "You are an adult."
        ELSE
            OUTPUT "You are a senior citizen."
        END IF
    END IF
END PROCEDURE

PROCEDURE TemperatureConverter()
    // Convert between Celsius and Fahrenheit
    DECLARE temp : REAL
    DECLARE unit : CHAR
    DECLARE converted : REAL
    
    OUTPUT ""
    OUTPUT "=== Temperature Converter ==="
    OUTPUT "Enter temperature: "
    INPUT temp
    OUTPUT "Enter unit (C for Celsius, F for Fahrenheit): "
    INPUT unit
    
    CASE OF unit
        'C', 'c' : converted ← (temp * 9/5) + 32
                   OUTPUT temp + "°C = " + ROUND(converted, 2) + "°F"
        'F', 'f' : converted ← (temp - 32) * 5/9
                   OUTPUT temp + "°F = " + ROUND(converted, 2) + "°C"
        OTHERWISE : OUTPUT "Invalid unit! Use C or F."
    END CASE
END PROCEDURE

PROCEDURE MathQuiz()
    // Simple math quiz with random numbers
    DECLARE num1, num2 : INTEGER
    DECLARE answer : INTEGER
    DECLARE userAnswer : INTEGER
    DECLARE correct : BOOLEAN
    
    OUTPUT ""
    OUTPUT "=== Math Quiz ==="
    
    num1 ← RANDOM(1, 10)
    num2 ← RANDOM(1, 10)
    answer ← num1 + num2
    
    OUTPUT "What is " + num1 + " + " + num2 + "? "
    INPUT userAnswer
    
    correct ← (userAnswer = answer)
    
    IF correct THEN
        OUTPUT "Correct! Well done!"
    ELSE
        OUTPUT "Incorrect. The answer is " + answer
    END IF
END PROCEDURE

PROCEDURE DisplayHelp()
    // Display help information
    OUTPUT ""
    OUTPUT "=== Help ==="
    OUTPUT "This menu system demonstrates:"
    OUTPUT "- Case statements for menu selection"
    OUTPUT "- Procedure calls for modular code"
    OUTPUT "- Input validation and error handling"
    OUTPUT "- User interface design"
    OUTPUT ""
    OUTPUT "Each menu option performs a different function:"
    OUTPUT "1. Collects and displays personal information"
    OUTPUT "2. Converts temperatures between units"
    OUTPUT "3. Presents a simple math quiz"
    OUTPUT "4. Shows this help information"
    OUTPUT "5. Exits the program"
END PROCEDURE

/*
Expected Output:
=== Main Menu ===
1. Personal Information
2. Temperature Converter
3. Simple Math Quiz
4. Display Help
5. Exit
Enter your choice (1-5): 1

=== Personal Information ===
Enter your name: John
Enter your age: 25
Hello John!
You are 25 years old.
You are an adult.

=== Main Menu ===
1. Personal Information
2. Temperature Converter
3. Simple Math Quiz
4. Display Help
5. Exit
Enter your choice (1-5): 5
Thank you for using the Menu System!

Complexity Analysis:
- Time Complexity: O(1) per menu operation
- Space Complexity: O(1) - constant memory usage
- Modular Design: Uses procedures for clean code organization
*/ 
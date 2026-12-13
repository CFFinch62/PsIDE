PROGRAM NumberGuessingGame
    // Number guessing game with hints
    // Demonstrates: Random numbers, Loops, Control structures, Input validation
    
    DECLARE secretNumber : INTEGER
    DECLARE guess : INTEGER
    DECLARE attempts : INTEGER
    DECLARE maxAttempts : INTEGER
    DECLARE gameWon : BOOLEAN
    
    // Initialize game
    maxAttempts ← 10
    attempts ← 0
    gameWon ← FALSE
    
    // Generate random number between 1 and 100
    secretNumber ← RANDOM(1, 100)
    
    OUTPUT "Welcome to Number Guessing Game!"
    OUTPUT "I'm thinking of a number between 1 and 100."
    OUTPUT "You have " + maxAttempts + " attempts to guess it."
    
    WHILE attempts < maxAttempts AND NOT gameWon
        attempts ← attempts + 1
        OUTPUT "Attempt " + attempts + " of " + maxAttempts + ": "
        INPUT guess
        
        // Validate input
        IF guess < 1 OR guess > 100 THEN
            OUTPUT "Please enter a number between 1 and 100."
            attempts ← attempts - 1  // Don't count invalid attempts
        ELSE
            // Check guess
            IF guess = secretNumber THEN
                OUTPUT "Congratulations! You guessed it in " + attempts + " attempts!"
                gameWon ← TRUE
            ELSE IF guess < secretNumber THEN
                OUTPUT "Too low! Try a higher number."
            ELSE
                OUTPUT "Too high! Try a lower number."
            END IF
            
            // Give hint every 3 attempts
            IF attempts MOD 3 = 0 AND NOT gameWon THEN
                IF secretNumber MOD 2 = 0 THEN
                    OUTPUT "Hint: The number is even."
                ELSE
                    OUTPUT "Hint: The number is odd."
                END IF
            END IF
        END IF
    END WHILE
    
    IF NOT gameWon THEN
        OUTPUT "Game Over! The number was " + secretNumber
    END IF
    
    OUTPUT "Thanks for playing!"
END PROGRAM

/*
Expected Output:
Welcome to Number Guessing Game!
I'm thinking of a number between 1 and 100.
You have 10 attempts to guess it.
Attempt 1 of 10: 50
Too high! Try a lower number.
Attempt 2 of 10: 25
Too low! Try a higher number.
Attempt 3 of 10: 37
Too low! Try a higher number.
Hint: The number is even.
Attempt 4 of 10: 42
Congratulations! You guessed it in 4 attempts!
Thanks for playing!

Complexity Analysis:
- Time Complexity: O(1) - fixed number of attempts
- Space Complexity: O(1) - constant memory usage
- Input Validation: Range checking for valid guesses
*/ 
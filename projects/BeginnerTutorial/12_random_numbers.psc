// Tutorial 12: Random Number Generation
// Learn how to generate random numbers for games, simulations, and examples

PRINT "=== Random Number Generation Tutorial ==="
PRINT ""

// Random numbers are essential for:
// - Games (dice, cards, random events)
// - Simulations (modeling real-world randomness)
// - Testing (generating test data)
// - Educational examples (varied outputs)

PRINT "1. RND() Function - Mathematical Foundation"
PRINT "=========================================="

// RND() returns a random REAL number between 0.0 and 1.0
// This is the mathematical foundation for all random number generation

DECLARE probability, sample1, sample2, sample3 : REAL

probability ← RND()
sample1 ← RND()
sample2 ← RND()
sample3 ← RND()

PRINT "RND() returns values between 0.0 and 1.0:"
PRINT "Sample 1:", sample1
PRINT "Sample 2:", sample2
PRINT "Sample 3:", sample3
PRINT ""

// Using RND() for probability decisions
PRINT "Using RND() for probability decisions:"
IF probability > 0.5 THEN
    PRINT "Random event occurred! (probability:", probability + ")"
ELSE
    PRINT "Random event did not occur (probability:", probability + ")"
ENDIF

PRINT ""

PRINT "2. RAND(x) Function - Beginner-Friendly"
PRINT "======================================="

// RAND(x) returns a random INTEGER between 0 and x-1
// This is perfect for most beginner programming needs

DECLARE dice, card, percentage, choice : INTEGER

// Simulate a 6-sided die (0-5, so we add 1 for 1-6)
dice ← RAND(6) + 1
PRINT "Dice roll (1-6):", dice

// Simulate drawing a card from a deck (0-51)
card ← RAND(52)
PRINT "Card number (0-51):", card

// Generate a percentage (0-99)
percentage ← RAND(100)
PRINT "Percentage (0-99):", percentage

// Make a random choice between 4 options (0-3)
choice ← RAND(4)
PRINT "Random choice (0-3):", choice

PRINT ""

PRINT "3. Practical Examples"
PRINT "===================="

// Example 1: Simple guessing game setup
PRINT "Example 1: Number Guessing Game Setup"
PRINT "------------------------------------"

DECLARE secret_number, player_guess : INTEGER
DECLARE hint_chance : REAL

secret_number ← RAND(10) + 1  // Random number 1-10
hint_chance ← RND()           // Random probability

PRINT "Secret number generated:", secret_number
PRINT "Hint probability:", hint_chance

IF hint_chance > 0.3 THEN
    IF secret_number > 5 THEN
        PRINT "Hint: The number is greater than 5"
    ELSE
        PRINT "Hint: The number is 5 or less"
    ENDIF
ELSE
    PRINT "No hint this time!"
ENDIF

PRINT ""

// Example 2: Random array generation
PRINT "Example 2: Random Test Data Generation"
PRINT "-------------------------------------"

DECLARE test_scores : ARRAY[1:5] OF INTEGER
DECLARE i : INTEGER

PRINT "Generating random test scores (60-100):"
FOR i ← 1 TO 5
    test_scores[i] ← RAND(41) + 60  // 60-100 range
    PRINT "Student " + STR(i) + " score:", test_scores[i]
NEXT i

PRINT ""

// Example 3: Coin flip simulation
PRINT "Example 3: Coin Flip Simulation"
PRINT "-------------------------------"

DECLARE flip_result : INTEGER
DECLARE heads_count, tails_count : INTEGER

heads_count ← 0
tails_count ← 0

PRINT "Flipping coin 10 times:"
FOR i ← 1 TO 10
    flip_result ← RAND(2)  // 0 or 1
    IF flip_result = 0 THEN
        PRINT "Flip " + STR(i) + ": Heads"
        heads_count ← heads_count + 1
    ELSE
        PRINT "Flip " + STR(i) + ": Tails"
        tails_count ← tails_count + 1
    ENDIF
NEXT i

PRINT "Results: " + STR(heads_count) + " heads, " + STR(tails_count) + " tails"

PRINT ""

// Example 4: Random color selection
PRINT "Example 4: Random Selection from Options"
PRINT "---------------------------------------"

DECLARE color_choice : INTEGER

FOR i ← 1 TO 5
    color_choice ← RAND(4)  // 0-3 for 4 colors
    
    PRINT "Random color " + STR(i) + ": ",
    
    CASE OF color_choice
        0: PRINT "Red"
        1: PRINT "Blue"
        2: PRINT "Green"
        3: PRINT "Yellow"
    ENDCASE
NEXT i

PRINT ""

// Example 5: Random password generation (simple)
PRINT "Example 5: Simple Random Number Generation"
PRINT "-----------------------------------------"

DECLARE random_id : INTEGER

PRINT "Generating random IDs:"
FOR i ← 1 TO 3
    random_id ← RAND(9000) + 1000  // 4-digit numbers (1000-9999)
    PRINT "ID " + STR(i) + ":", random_id
NEXT i

PRINT ""

PRINT "4. Mathematical Scaling with RND()"
PRINT "=================================="

// Advanced: Using RND() for probability decisions
DECLARE weather_chance, event_chance : REAL
DECLARE will_rain, special_event : BOOLEAN

weather_chance ← RND()
event_chance ← RND()

PRINT "Weather probability:", weather_chance
PRINT "Event probability:", event_chance

// Use RND() for probability-based decisions
will_rain ← weather_chance > 0.3  // 30% chance of rain
special_event ← event_chance > 0.9  // 10% chance of special event

IF will_rain THEN
    PRINT "It will rain today!"
ELSE
    PRINT "It will be sunny today!"
ENDIF

IF special_event THEN
    PRINT "A special event will occur!"
ELSE
    PRINT "Normal day ahead."
ENDIF

PRINT ""

PRINT "5. Best Practices"
PRINT "================"

PRINT "✅ Use RAND(x) for:"
PRINT "   - Dice rolls: RAND(6) + 1"
PRINT "   - Array indices: RAND(array_size)"
PRINT "   - Menu choices: RAND(number_of_options)"
PRINT "   - Simple games and simulations"
PRINT ""

PRINT "✅ Use RND() for:"
PRINT "   - Probability decisions: IF RND() > 0.5"
PRINT "   - Weather simulations: RND() > 0.3 for rain"
PRINT "   - Event chances: RND() > 0.9 for rare events"
PRINT "   - Mathematical foundations"
PRINT ""

PRINT "✅ Common patterns:"
PRINT "   - Dice (1-6): RAND(6) + 1"
PRINT "   - Percentage (0-99): RAND(100)"
PRINT "   - True/False: RAND(2) = 1"
PRINT "   - Custom range: RAND(max-min+1) + min"

PRINT ""
PRINT "=== Summary ==="
PRINT "Random numbers make programs more interesting and realistic!"
PRINT "- RND() gives you mathematical flexibility (0.0 to 1.0)"
PRINT "- RAND(x) gives you beginner-friendly integers (0 to x-1)"
PRINT "- Perfect for games, simulations, and educational examples"
PRINT "- Essential tool for any programmer's toolkit!"

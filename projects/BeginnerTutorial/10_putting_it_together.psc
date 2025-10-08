// Tutorial 10: Putting It All Together
// A comprehensive program using all the concepts you've learned

// This program is a Student Grade Management System
// It demonstrates: variables, arrays, loops, functions, procedures, 
// IF statements, CASE statements, and string manipulation

// Global variables and arrays
DECLARE student_names : ARRAY[1:5] OF STRING
DECLARE student_grades : ARRAY[1:5] OF REAL
DECLARE student_count : INTEGER
DECLARE menu_choice : INTEGER

// Initialize the system
PROCEDURE InitializeSystem()
    student_count ← 0
    PRINT "=== Student Grade Management System ==="
    PRINT "System initialized successfully!"
    PRINT ""
ENDPROCEDURE

// Function to calculate letter grade from numeric grade
FUNCTION GetLetterGrade(numeric_grade : REAL) RETURNS CHAR
    IF numeric_grade >= 90 THEN
        RETURN 'A'
    ELSE
        IF numeric_grade >= 80 THEN
            RETURN 'B'
        ELSE
            IF numeric_grade >= 70 THEN
                RETURN 'C'
            ELSE
                IF numeric_grade >= 60 THEN
                    RETURN 'D'
                ELSE
                    RETURN 'F'
                ENDIF
            ENDIF
        ENDIF
    ENDIF
ENDFUNCTION

// Function to calculate GPA from letter grade
FUNCTION GetGPA(letter_grade : CHAR) RETURNS REAL
    CASE OF letter_grade
        'A' : RETURN 4.0
        'B' : RETURN 3.0
        'C' : RETURN 2.0
        'D' : RETURN 1.0
        'F' : RETURN 0.0
        OTHERWISE : RETURN 0.0
    ENDCASE
ENDFUNCTION

// Procedure to add a new student
PROCEDURE AddStudent()
    DECLARE name : STRING
    DECLARE grade : REAL
    
    IF student_count >= 5 THEN
        PRINT "Error: Maximum 5 students allowed!"
        RETURN
    ENDIF
    
    student_count ← student_count + 1
    
    PRINT "Enter student name:"
    INPUT name
    student_names[student_count] ← name
    
    PRINT "Enter student grade (0-100):"
    INPUT grade
    
    // Validate grade
    IF grade < 0 OR grade > 100 THEN
        PRINT "Invalid grade! Setting to 0."
        grade ← 0
    ENDIF
    
    student_grades[student_count] ← grade
    
    PRINT "Student " + name + " added successfully!"
    PRINT "Grade: " + grade + " (Letter: " + GetLetterGrade(grade) + ")"
    PRINT ""
ENDPROCEDURE

// Procedure to display all students
PROCEDURE DisplayAllStudents()
    DECLARE i : INTEGER
    DECLARE letter_grade : CHAR
    DECLARE gpa : REAL
    
    IF student_count = 0 THEN
        PRINT "No students in the system."
        RETURN
    ENDIF
    
    PRINT "=== All Students ==="
    PRINT "Name" + "          " + "Grade" + "  " + "Letter" + "  " + "GPA"
    PRINT "----------------------------------------"
    
    FOR i ← 1 TO student_count
        letter_grade ← GetLetterGrade(student_grades[i])
        gpa ← GetGPA(letter_grade)
        
        PRINT student_names[i] + "        " + student_grades[i] + "    " + letter_grade + "     " + gpa
    NEXT i
    PRINT ""
ENDPROCEDURE

// Function to calculate class average
FUNCTION CalculateClassAverage() RETURNS REAL
    DECLARE total : REAL
    DECLARE i : INTEGER
    
    IF student_count = 0 THEN
        RETURN 0
    ENDIF
    
    total ← 0
    FOR i ← 1 TO student_count
        total ← total + student_grades[i]
    NEXT i
    
    RETURN total / student_count
ENDFUNCTION

// Procedure to show class statistics
PROCEDURE ShowStatistics()
    DECLARE i : INTEGER
    DECLARE highest, lowest, average : REAL
    DECLARE highest_name, lowest_name : STRING
    
    IF student_count = 0 THEN
        PRINT "No students to analyze."
        RETURN
    ENDIF
    
    // Find highest and lowest grades
    highest ← student_grades[1]
    lowest ← student_grades[1]
    highest_name ← student_names[1]
    lowest_name ← student_names[1]
    
    FOR i ← 2 TO student_count
        IF student_grades[i] > highest THEN
            highest ← student_grades[i]
            highest_name ← student_names[i]
        ENDIF
        
        IF student_grades[i] < lowest THEN
            lowest ← student_grades[i]
            lowest_name ← student_names[i]
        ENDIF
    NEXT i
    
    average ← CalculateClassAverage()
    
    PRINT "=== Class Statistics ==="
    PRINT "Number of students: " + student_count
    PRINT "Class average: " + average
    PRINT "Highest grade: " + highest + " (" + highest_name + ")"
    PRINT "Lowest grade: " + lowest + " (" + lowest_name + ")"
    PRINT "Class letter grade: " + GetLetterGrade(average)
    PRINT ""
ENDPROCEDURE

// Procedure to search for a student
PROCEDURE SearchStudent()
    DECLARE search_name : STRING
    DECLARE i : INTEGER
    DECLARE found : BOOLEAN
    
    PRINT "Enter student name to search:"
    INPUT search_name
    
    found ← FALSE
    
    FOR i ← 1 TO student_count
        IF student_names[i] = search_name THEN
            found ← TRUE
            PRINT "Student found!"
            PRINT "Name: " + student_names[i]
            PRINT "Grade: " + student_grades[i]
            PRINT "Letter Grade: " + GetLetterGrade(student_grades[i])
            PRINT "GPA: " + GetGPA(GetLetterGrade(student_grades[i]))
        ENDIF
    NEXT i
    
    IF NOT found THEN
        PRINT "Student '" + search_name + "' not found."
    ENDIF
    PRINT ""
ENDPROCEDURE

// Procedure to display the main menu
PROCEDURE ShowMenu()
    PRINT "=== Main Menu ==="
    PRINT "1. Add Student"
    PRINT "2. Display All Students"
    PRINT "3. Show Statistics"
    PRINT "4. Search Student"
    PRINT "5. Exit"
    PRINT "Enter your choice (1-5):"
ENDPROCEDURE

// Main program starts here
CALL InitializeSystem()

// Main program loop
REPEAT
    CALL ShowMenu()
    INPUT menu_choice
    
    CASE OF menu_choice
        1 : CALL AddStudent()
        2 : CALL DisplayAllStudents()
        3 : CALL ShowStatistics()
        4 : CALL SearchStudent()
        5 : PRINT "Thank you for using the Grade Management System!"
        OTHERWISE : PRINT "Invalid choice! Please select 1-5."
    ENDCASE
    
    // Pause before showing menu again (except for exit)
    IF menu_choice <> 5 THEN
        PRINT "Press Enter to continue..."
        INPUT menu_choice  // Dummy input to pause
    ENDIF
    
UNTIL menu_choice = 5

PRINT "Program ended successfully!"

// What this program demonstrates:
//
// 1. VARIABLES: Used for storing menu choices, counts, names, grades
// 2. ARRAYS: student_names and student_grades arrays store multiple values
// 3. LOOPS: FOR loops for processing arrays, REPEAT-UNTIL for main menu
// 4. FUNCTIONS: GetLetterGrade, GetGPA, CalculateClassAverage return values
// 5. PROCEDURES: Organized code into reusable blocks for different features
// 6. IF STATEMENTS: Used for validation and conditional logic
// 7. CASE STATEMENTS: Clean menu handling
// 8. STRING MANIPULATION: Concatenation for formatted output
// 9. INPUT/OUTPUT: Getting user input and displaying formatted results
// 10. PROGRAM STRUCTURE: Logical organization with initialization and main loop
//
// This is a complete, functional program that could be extended with:
// - File I/O to save/load student data
// - More complex grade calculations
// - Additional student information (ID, courses, etc.)
// - Better input validation
// - Sorting capabilities
//
// Congratulations! You've learned all the fundamental programming concepts! 
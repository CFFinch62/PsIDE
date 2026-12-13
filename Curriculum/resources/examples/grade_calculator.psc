PROGRAM GradeCalculator
    // Grade calculator with letter grade conversion
    // Demonstrates: If-else statements, Nested conditions, Input validation
    
    DECLARE score : REAL
    DECLARE letterGrade : STRING
    DECLARE totalStudents : INTEGER
    DECLARE currentStudent : INTEGER
    DECLARE classAverage : REAL
    DECLARE totalScore : REAL
    
    totalStudents ← 0
    totalScore ← 0
    
    OUTPUT "=== Grade Calculator ==="
    OUTPUT "Enter student scores (enter -1 to finish):"
    
    // Get scores from user
    WHILE TRUE
        OUTPUT "Enter score for student " + (totalStudents + 1) + " (0-100): "
        INPUT score
        
        IF score = -1 THEN
            BREAK
        END IF
        
        // Validate score
        IF score < 0 OR score > 100 THEN
            OUTPUT "Invalid score! Please enter a value between 0 and 100."
        ELSE
            totalStudents ← totalStudents + 1
            totalScore ← totalScore + score
            
            // Determine letter grade
            IF score >= 90 THEN
                letterGrade ← "A"
            ELSE IF score >= 80 THEN
                letterGrade ← "B"
            ELSE IF score >= 70 THEN
                letterGrade ← "C"
            ELSE IF score >= 60 THEN
                letterGrade ← "D"
            ELSE
                letterGrade ← "F"
            END IF
            
            // Add plus/minus for grades A-D
            IF letterGrade ≠ "F" THEN
                IF score MOD 10 >= 7 THEN
                    letterGrade ← letterGrade + "+"
                ELSE IF score MOD 10 <= 2 THEN
                    letterGrade ← letterGrade + "-"
                END IF
            END IF
            
            OUTPUT "Student " + totalStudents + ": " + score + "% = " + letterGrade
        END IF
    END WHILE
    
    // Calculate and display class statistics
    IF totalStudents > 0 THEN
        classAverage ← totalScore / totalStudents
        
        OUTPUT ""
        OUTPUT "=== Class Summary ==="
        OUTPUT "Total students: " + totalStudents
        OUTPUT "Class average: " + ROUND(classAverage, 2) + "%"
        
        // Determine class performance level
        IF classAverage >= 90 THEN
            OUTPUT "Class performance: Excellent"
        ELSE IF classAverage >= 80 THEN
            OUTPUT "Class performance: Good"
        ELSE IF classAverage >= 70 THEN
            OUTPUT "Class performance: Satisfactory"
        ELSE IF classAverage >= 60 THEN
            OUTPUT "Class performance: Needs Improvement"
        ELSE
            OUTPUT "Class performance: Poor"
        END IF
    ELSE
        OUTPUT "No valid scores entered."
    END IF
    
    OUTPUT "Thank you for using Grade Calculator!"
END PROGRAM

/*
Expected Output:
=== Grade Calculator ===
Enter student scores (enter -1 to finish):
Enter score for student 1 (0-100): 95
Student 1: 95% = A
Enter score for student 2 (0-100): 87
Student 2: 87% = B+
Enter score for student 3 (0-100): 72
Student 3: 72% = C-
Enter score for student 4 (0-100): 55
Student 4: 55% = F
Enter score for student 5 (0-100): -1

=== Class Summary ===
Total students: 4
Class average: 77.25%
Class performance: Satisfactory
Thank you for using Grade Calculator!

Complexity Analysis:
- Time Complexity: O(n) where n is number of students
- Space Complexity: O(1) - constant memory usage
- Input Validation: Score range checking
*/ 
# PsIDE Assignments and Projects

This document outlines the assignments and projects for the PsIDE curriculum module, providing detailed requirements, objectives, and assessment criteria for each.

## Module 1 Assignment: Simple Calculator

**Objective:** Create a calculator program that demonstrates understanding of variables, basic operations, input/output, and simple decision making.

**Requirements:**
1. Prompt the user to enter two numbers
2. Prompt the user to select an operation (+, -, *, /)
3. Perform the calculation
4. Handle division by zero with appropriate error message
5. Display the result with appropriate formatting
6. Allow the user to perform another calculation or exit

**Expected Pseudocode Elements:**
- Variable declarations
- INPUT/OUTPUT statements
- IF/THEN/ELSE for operation selection
- Error handling for division by zero
- Basic arithmetic operations

**SCAT Integration:**
- Use SCAT to analyze the algorithm's efficiency
- Identify all operations with O(1) complexity
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete pseudocode file (.pscode extension)
- Brief explanation of your approach (comments in code)
- Screenshot of successful execution with different operations
- SCAT analysis report

**Grading Rubric:**
- Functionality (40%): Program works as specified
- Code Quality (30%): Well-structured, readable code with proper naming conventions
- Error Handling (20%): Properly handles invalid inputs and edge cases
- SCAT Analysis (10%): Correct use of SCAT for algorithm analysis

## Module 2 Assignment: Grade Calculator

**Objective:** Create a grade calculator that demonstrates understanding of complex conditionals, decision structures, and logical operators.

**Requirements:**
1. Prompt the user to enter scores for at least 3 different subjects
2. Calculate the average score
3. Determine letter grade based on the following criteria:
   - A: 90-100
   - B: 80-89
   - C: 70-79
   - D: 60-69
   - F: Below 60
4. Provide additional feedback based on:
   - If all scores are above 90: "Excellent work across all subjects!"
   - If any score is below 60: "Needs improvement in [subject]"
   - If average is above 80 but any subject is below 70: "Good overall, but focus needed on [subject]"
5. Allow user to enter grades for another student or exit

**Expected Pseudocode Elements:**
- Array or multiple variables for subject scores
- Arithmetic operations for calculating average
- Nested IF or CASE statements for grade determination
- Complex logical conditions for feedback
- Looping for multiple student grade calculation

**SCAT Integration:**
- Use SCAT to analyze the decision structure complexity
- Compare efficiency of nested IF vs. CASE implementation
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete pseudocode file (.pscode extension)
- Brief explanation of your approach (comments in code)
- Screenshots showing execution with different grade scenarios
- SCAT analysis report

**Grading Rubric:**
- Functionality (35%): Program works as specified
- Conditional Logic (30%): Properly implemented and efficient decision structures
- Code Quality (25%): Well-structured, readable code with proper naming conventions
- SCAT Analysis (10%): Correct use of SCAT for comparing conditional structures

## Module 3 Assignment: Pattern Printer

**Objective:** Create a pattern printing program that demonstrates understanding of loops, nested loops, and algorithm design.

**Requirements:**
1. Prompt the user to input dimensions (height and width)
2. Offer a menu of at least 3 different patterns to print:
   - Pattern 1: Rectangle of asterisks
   ```
   ****
   ****
   ****
   ```
   - Pattern 2: Right triangle
   ```
   *
   **
   ***
   ****
   ```
   - Pattern 3: Hollow rectangle
   ```
   ****
   *  *
   *  *
   ****
   ```
3. Generate the selected pattern according to user dimensions
4. Allow the user to select another pattern or exit

**Expected Pseudocode Elements:**
- INPUT/OUTPUT for dimensions and pattern selection
- FOR or WHILE loops for pattern generation
- Nested loops for 2D pattern creation
- IF conditions for pattern-specific logic
- CASE statement for pattern selection

**SCAT Integration:**
- Use SCAT to analyze loop complexity
- Identify O(n²) operations in nested loops
- Compare efficiency of different pattern implementations
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete pseudocode file (.pscode extension)
- Brief explanation of your approach for each pattern (comments in code)
- Screenshots showing successful pattern generation
- SCAT analysis report

**Grading Rubric:**
- Functionality (35%): All patterns generate correctly
- Loop Implementation (30%): Proper use of loops and nested loops
- Code Organization (25%): Well-structured, modular code
- SCAT Analysis (10%): Correct identification of loop complexity

## Module 4 Final Project: Sorting Algorithm Implementation

**Objective:** Implement a sorting program that demonstrates understanding of arrays, functions, algorithms, and algorithm analysis.

**Requirements:**
1. Create a program that:
   - Takes an array of integer values as input (at least 10 values)
   - Implements at least two different sorting algorithms:
     - Bubble Sort (required)
     - One additional algorithm (Selection Sort, Insertion Sort, etc.)
   - Allows the user to select which algorithm to use
   - Displays the sorted array
   - Shows the number of comparisons and swaps performed
2. Implement the sorting algorithms as separate functions/procedures
3. Include appropriate documentation and comments
4. Handle edge cases (empty array, already sorted array, etc.)

**Expected Pseudocode Elements:**
- Array declaration and manipulation
- Function/procedure definitions with parameters
- Loop structures (nested loops for sorting)
- Conditional statements for comparisons
- Swap operations for rearranging elements
- Variable tracking for operations count

**SCAT Integration:**
- Use SCAT to analyze the time complexity of each algorithm
- Compare the efficiency of your two implementations
- Analyze best-case and worst-case scenarios
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete pseudocode file (.pscode extension)
- Documentation of each sorting algorithm implemented
- Analysis of algorithm performance differences
- Screenshots showing successful sorting with both algorithms
- SCAT analysis report comparing the algorithms

**Grading Rubric:**
- Functionality (30%): Sorting algorithms work correctly
- Algorithm Implementation (25%): Accurate implementation of sorting algorithms
- Code Quality (20%): Well-structured, readable, and properly documented code
- Analysis (15%): Thoughtful comparison of algorithm performance
- SCAT Analysis (10%): Correct use of SCAT for algorithm comparison

## Challenge Extensions (Optional)

For students seeking additional challenge, the following extensions can be applied to any assignment:

1. **Enhanced User Experience:**
   - Implement input validation with helpful error messages
   - Create a more interactive user interface
   - Add color or formatting to output (if supported)

2. **Algorithm Optimization:**
   - Implement and analyze optimized versions of algorithms
   - Compare and document performance improvements

3. **Additional Functionality:**
   - Extend basic requirements with additional features
   - Create alternative solutions using different approaches

4. **Advanced SCAT Analysis:**
   - Perform deeper analysis of algorithm behavior
   - Document optimization opportunities identified by SCAT

Challenge extensions can earn up to 10% bonus points on any assignment.

## Submission Guidelines

For all assignments:

1. Use proper file naming convention: `[StudentName]_PsIDE_Module[Number].[extension]`
2. Include a header comment block with:
   - Your name
   - Assignment name
   - Date
   - Brief description of program
3. Comment your code appropriately:
   - Function/procedure descriptions
   - Complex logic explanations
   - Do not over-comment obvious operations
4. Submit both your pseudocode file and SCAT analysis
5. Ensure your pseudocode follows Cambridge 9618 specifications

---

© 2025 Chuck Finch - Fragillidae Software

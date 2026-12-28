# SWYNEX-Specify-Logic
SWYNEX VLSI Design Internship – Task 01: Specify Logic

# SWYNEX VLSI Design Internship – Task 01
## Project: Specify Logic

 1. Objective
To analyze the given synthetic input data, identify the Boolean logic, prepare a truth table, document design assumptions, and validate the logic.

 2. Tools Used
- Microsoft Excel
- CSV files
- Windows Snipping Tool for evidence screenshots

 3. Input Files
- practice-data.csv
- data-dictionary.csv
- validation-template.csv

 4. Design Logic
Boolean equation:

Y = (NOT Reset) AND Enable AND Input_A AND Input_B

The output is HIGH only when Reset = 0, Enable = 1, Input_A = 1 and Input_B = 1.

 5. Design Assumptions
- Reset polarity: Active HIGH
- Reset output: 0
- Enable polarity: Active HIGH
- Output width: 1 bit
- Logic type: Combinational
- Clock behavior: Not specified in the input dataset
- Missing or invalid binary inputs: Rejected as Invalid

 6. Steps Performed
1. Examined the input data and data dictionary.
2. Created a separate working copy of the input data.
3. Derived the Boolean equation.
4. Created the truth table containing all 16 input combinations.
5. Documented design assumptions.
6. Prepared three validation cases.

 7. Validation Summary
- _T01: Normal input — Expected output 1.
- _T02: Missing input — Expected result Invalid.
- _T03: Invalid reset value — Expected result Invalid.

Observed results and evidence are recorded in the validation report.

 8. Limitations
- The dataset does not specify clock behavior.
- Synchronous and asynchronous reset behavior cannot be determined.
- This is a simulated learning exercise, not a production hardware design.

 9. Data Safety
All practice data is synthetic and intended only for educational purposes.

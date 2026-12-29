# SWYNEX Technologies - Verilog Design Task 02

## 1. Project Objective
To implement and verify a digital controller using Verilog HDL based on the supplied truth table.

## 2. Design Logic
Boolean expression:

`out = (~reset) & enable & input_a & input_b`

The output becomes HIGH only when reset is LOW and all other control inputs are HIGH.

## 3. RTL Implementation
- Language: Verilog HDL
- Design module: controller
- Design type: Combinational logic
- Simulator: Icarus Verilog

## 4. Verification
A Verilog testbench was developed to test all 16 possible binary input combinations.

## 5. Simulation Results
- Total test cases: 16
- Passed: 16
- Failed: 0

Simulation Status: PASS

## 6. Additional Diagnostic Tests
- T02: Unknown input propagation diagnostic.
- T03: Unknown reset propagation diagnostic.
- Both behaviors are not specified in the supplied requirements.
- These diagnostics are not treated as functional specification passes.

## 7. Limitations
- Missing-input behavior is not specified in the supplied data dictionary.
- Constraint-violation behavior is not specified.
- Binary functional verification covers all 16 input combinations.

## 8. Project Files
- rtl/controller.v - RTL source code
- rtl/controller_tb.v - Main testbench
- rtl/t02_test_tb.v - T02 diagnostic testbench
- rtl/unknown_test_tb.v - T03 diagnostic testbench
- evidence/all_cases.png - Simulation screenshot
- evidence/missing_t02.png - T02 screenshot
- evidence/simulation_results.txt - Main simulation output
- evidence/T02_missing_input.txt - T02 evidence
- evidence/T03_constraint_test.txt - T03 evidence
- validation-template.csv - Validation report


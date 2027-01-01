# SWYNEX - Task 4: Document Timing and Results (Digital Controller)

## Overview
Final timing and verification report for the combinational Digital Controller (`out = (~reset) & enable & input_a & input_b`) simulated with Icarus Verilog 12.0 on EDA Playground using `practice-data (3).csv`.

## Timing & Simulation Results
- **Total Simulation Window:** 160 ns (`0 ps` to `160,000 ps`, 16 vectors × 10 ns step).
- **Functional Pass Rate:** 16 / 16 test cases (`T01–T16`) `PASS`.
- **Assertion Window:** `out = 1` only at `T08` (`reset=0, enable=1, input_a=1, input_b=1`), spanning `70 ns – 80 ns`.
- **Reset Dominance:** `T09–T16` (`reset=1`) all stay at `out = 0`.

## Decisions, Assumptions & Limitations
- **Decisions:** Retained combinational `always @(*)` model with active-high reset-to-zero behavior; added explicit `` `timescale 1ns/1ps `` to both `digital_controller.v` and `tb_digital_controller.v` so compilation completes with zero warnings.
- **Assumptions:** Synthetic 16-row dataset represents complete input space; zero-delay combinational evaluation is acceptable at behavioral level.
- **Limitations:** No clock tree, setup/hold timing arcs, or synthesis gate delays modeled.

## Evidence & Files
- RTL & Testbench: `digital_controller.v`, `tb_digital_controller.v`
- Dataset & Validation: `data-dictionary (3).csv`, `practice-data (3).csv`, `validation-template (3).csv`
- Captures: Simulation log (`T01–T16 PASS`) and EPWave waveform screenshot (`Screenshot 2027-01-01 222748.png`)

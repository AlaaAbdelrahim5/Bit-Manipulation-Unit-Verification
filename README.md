# Bit Manipulation Unit (BMU) Verification

A comprehensive UVM-based verification environment for a RISC-V Bit Manipulation Unit (BMU) implementing Zba, Zbb, Zbs, and Zbp extensions.

## Project Overview

This project provides a complete verification testbench for a hardware Bit Manipulation Unit designed for RISC-V processors. The BMU accelerates common bit manipulation operations that are frequently used in cryptography, data compression, and general-purpose computing.

### Supported RISC-V Extensions

- **Zba (Address Generation)**: Instructions for shifted-add operations (sh1add, sh2add, sh3add)
- **Zbb (Basic Bit Manipulation)**: Core bit manipulation operations including:
  - Logic operations (OR, XOR, AND)
  - Count operations (CLZ, CTZ, CPOP - count leading/trailing zeros, population count)
  - Min/Max operations
  - Sign/Zero extension (SEXT.B, SEXT.H)
  - Set-less-than operations (SLT, SLTU)
- **Zbs (Single-Bit Operations)**: Bit set, clear, invert, and extract operations (BSET, BCLR, BINV, BEXT)
- **Zbp (Permutation)**: Advanced operations including:
  - Shift operations (SRL, SRA, ROR - shift right logical/arithmetic, rotate right)
  - Pack/Unpack operations
  - Generalized reverse (GREV)

### Design Under Test (DUT)

The RTL design (`rtl/Bit_Manipulation_Unit.sv`) is a 32-bit bit manipulation unit with:
- Clock and reset signals
- Valid input for transaction control
- CSR (Control and Status Register) interface for read/write operations
- Dual operand inputs (a_in, b_in) for arithmetic and logical operations
- 32-bit result output with error signaling

## Testbench Architecture

The verification environment follows UVM methodology with a layered architecture:

### Components

```
bmu_environment
├── bmu_agent
│   ├── bmu_sequencer      // Generates transaction sequences
│   ├── bmu_driver         // Drives transactions to DUT
│   └── bmu_monitor        // Observes DUT interface
├── bmu_scoreboard         // Checks functional correctness
└── bmu_subscriber         // Coverage collector
```

### Directory Structure

- **`rtl/`**: Design Under Test (DUT)
  - `Bit_Manipulation_Unit.sv`: Main BMU module
  - `library/`: RTL definitions and parameters
  
- **`tb/`**: Testbench components
  - `agent/`: UVM agent components (driver, monitor, sequencer, sequence items)
  - `environment/`: UVM environment and scoreboard
  - `interfaces/`: SystemVerilog interfaces for DUT connections
  - `sequences/`: Directed and random test sequences for each operation
  - `tests/`: UVM test classes targeting specific functionality
  - `top/`: Top-level testbench module
  - `pkg/`: Package file including all testbench components

- **`scripts/`**: Simulation and debug scripts
- **`docs/`**: Documentation files

### Available Tests

- **`bmu_random_test`**: Randomized testing across all operations
- **`bmu_regression_test`**: Comprehensive regression suite
- **`bmu_full_coverage_test`**: 100% coverage test
- **`bmu_reset_operation`**: Reset and initialization sequence tests
- **`bmu_valid_bit`**: Valid signal control testing
- **`bmu_csr_operations`**: CSR read/write operations
- **`bmu_logic_operations`**: Logic operations (OR, XOR, AND)
- **`bmu_shifting_operations`**: Shift and rotate operations
- **`bmu_arithmetic_operations`**: Arithmetic operations (ADD, SUB)
- **`bmu_zba_operations`**: Zba extension tests
- **`bmu_zbb_operations`**: Zbb extension tests
- **`bmu_zbp_operations`**: Zbp extension tests
- **`bmu_zbs_operations`**: Zbs extension tests

## How to Simulate

### Prerequisites

- Cadence Xcelium simulator
- SystemVerilog and UVM support
- RISC-V RTL package

### Run Simulation (Command Line)

```bash
chmod +x scripts/simvision.sh
./scripts/simvision.sh
```

### Run with Verisium Debug GUI
```bash
chmod +x scripts/verisium.sh
./scripts/verisium.sh
```

### View Coverage
```bash
imc &
```

-### Simulation Outputs

- **Waveforms and simulator outputs**: By default all simulation-generated files are placed in the `sim/` directory. You can override this with the `SIM_OUT` environment variable or plusarg (e.g. `SIM_OUT=sim_results`). The main waveform file is `bmu_waveform.vcd` inside that directory.
- **Example**: `SIM_OUT=sim_results ./scripts/simvision.sh`
- **Coverage**: `cov_work/` directory with functional and code coverage data
- **Logs**: `xcelium.d/` for simulation logs and history
- **Debug Logs**: `verisium_debug_logs/` for debug session information

## Features

- ✅ Complete UVM testbench with layered architecture
- ✅ Functional coverage for all bit manipulation operations
- ✅ Self-checking scoreboard with reference model
- ✅ Randomized and directed test sequences
- ✅ Transaction-level modeling
- ✅ Waveform generation for debug
- ✅ Regression test suite

## Verification Strategy

1. **Transaction-Level Testing**: Each operation is tested through UVM sequences
2. **Self-Checking**: Scoreboard compares DUT outputs with expected results
3. **Coverage-Driven**: Functional coverage tracks operation coverage
4. **Randomization**: Constrained-random testing for corner cases
5. **Regression**: Comprehensive test suite for CI/CD integration

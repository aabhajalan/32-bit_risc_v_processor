# WiSH RISC-V Processor Verification

This repository contains the Verilog implementation and cocotb-based verification environment for a modular RV32I RISC-V processor developed as part of the **WiSH 2025 Bootcamp**.

## Repository Structure

```
.
├── ver/                 # Verilog RTL modules
├── sim/                 # Processor-level verification
├── sim_submodules/      # Individual module verification
└── README.md
```

### `ver/`

Contains the RTL implementation of the processor and its submodules.

Some of the implemented modules include:

- ALU
- ALU Core
- Instruction Fetch Unit (IFU)
- Instruction Decode Unit (IDU)
- Instruction Execute Unit (IEU)
- Register File
- Branch Unit
- Jump Unit
- Memory Interface
- Load/Store Units
- Instruction/Data Arbiter
- Top-level Processor

---

### `sim/`

Contains cocotb-based tests for complete processor verification.

Includes:

- Processor-level testbenches
- Common utility functions
- RISC-V instruction generators
- Firmware build system
- Example C programs for execution

Waveforms are generated inside:

```
sim/sim_build/
```

---

### `sim_submodules/`

Contains unit tests for individual RTL modules.

Each module has an independent cocotb testbench.

Example tests:

- test_alu.py
- test_branch.py
- test_ifu.py
- test_mem.py
- test_regfile.py
- test_jump.py
- test_load.py
- test_store.py

Generated waveforms are stored in:

```
sim_submodules/sim_build/
```

---

## Prerequisites

- Python 3
- Icarus Verilog
- GTKWave
- cocotb

Install cocotb using:

```bash
pip install cocotb
```

---

## Running Module-Level Tests

Navigate to:

```bash
cd sim_submodules
```

Run any module test using:

```bash
make tname=<module_name>
```

Examples:

```bash
make tname=alu
make tname=branch
make tname=regfile
make tname=ifu
```

Generated waveform:

```
sim_build/<module>.vcd
```

Example:

```
sim_build/branch.vcd
```

Open with GTKWave:

```bash
gtkwave sim_build/branch.vcd
```

---

## Running Processor-Level Tests

Navigate to:

```bash
cd sim
```

Run:

```bash
make
```

Waveform:

```
sim_build/processor.vcd
```

---

## Firmware

Firmware sources are located under

```
sim/firmware/examples/
```

The firmware build system generates:

- ELF
- BIN
- HEX
- Assembly listing
- Linker map

---

## Verification Framework

- **Simulator:** Icarus Verilog
- **Testbench:** cocotb
- **Waveform Viewer:** GTKWave

---

## Features Verified

- Arithmetic and Logic Operations
- Register File
- Immediate Decoding
- Branch Instructions
- Jump Instructions
- Load Instructions
- Store Instructions
- Instruction Fetch
- Memory Interface
- Processor-Level Execution

---

## Waveform Generation

Waveform dumping is enabled automatically.

Generated VCD files can be viewed using GTKWave for signal-level debugging.

---

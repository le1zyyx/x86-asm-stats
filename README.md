# x86-asm-stats

16-bit x86 Assembly coursework and a capstone project built around DOS file I/O, signed integer normalization, two's complement encoding, and basic statistics.

## Overview

I built this repository around a 16-bit real-mode capstone (`project/`) written for TASM/DOSBox. The assembly program reads signed integer input from a file, clamps values to the 16-bit signed range, and produces a 16-bit two's complement binary representation. The Python reference model in the same folder keeps the same numeric rules and covers the full processing pipeline used in the coursework variant: clamping, binary mapping, Bubble Sort, median, and integer average.

The `labs/` directory contains standalone x86 assembly exercises (procedures, interrupts, console I/O, and basic control flow) kept as source files.

## Low-Level Architecture

- **16-bit real-mode memory model:** The capstone uses the small model (`.model small`, `.stack 100h`) with separate code and data segments and 16-bit registers.
- **DOS `int 21h` file I/O:** Input is read from `test.in` using DOS services (`AH=3Dh` open, `AH=3Fh` read, `AH=3Eh` close). Output is printed with DOS string output (`AH=09h`).
- **Two's complement encoding:** Parsed values are normalized to the signed 16-bit range `[-32768, 32767]`. Negative values are represented as 16-bit two's complement bit patterns (for example, `-1 -> 1111111111111111`, `-32768 -> 1000000000000000`).
- **In-memory Bubble Sort:** The reference pipeline sorts normalized values with Bubble Sort before computing statistics.
- **Median and integer average:** The reference pipeline computes the median (for an even count, the integer average of the two middle values) and the integer average of the sorted values.

## Repository Structure

```text
.
├── project/
│   ├── project.asm      # 16-bit TASM/DOS capstone source
│   ├── project.py       # Reference model for the numeric pipeline
│   ├── test.in          # Sample input
│   └── test2.in         # Sample input
├── labs/
│   ├── lab02/           # Early assembly exercises
│   ├── lab03/           # Register and data movement exercises
│   ├── lab04/           # Procedure and arithmetic exercises
│   └── lab09/           # String/output routine exercise
├── tests/
│   └── test_reference_model.py
└── .github/workflows/ci.yml
```

## How to Assemble & Run in DOSBox/TASM

1. Mount the repository in DOSBox and enter the project directory:

```text
mount c /path/to/x86-asm-stats
c:
cd project
```

2. Assemble and link with TASM/TLINK:

```text
tasm project.asm
tlink project.obj
```

3. Run the program (it reads `test.in` from the current directory):

```text
project.exe
```

The program prints the 16-bit binary representation of the parsed input value.

To run the full reference pipeline on sample data with Python:

```bash
python3 project/project.py < project/test2.in
```

## Running Reference Tests

Install `pytest` and run the test suite from the repository root:

```bash
python3 -m pip install pytest
pytest -v
```

The tests cover clamping, two's complement edge cases, Bubble Sort, median, average, and the sample inputs in `project/test.in` and `project/test2.in`.

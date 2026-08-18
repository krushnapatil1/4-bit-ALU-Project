# 4-Bit ALU — RTL Design and Verification

## 📌 Project Overview

This project implements a **4-bit Arithmetic Logic Unit (ALU)** using **Verilog HDL**.

The ALU is a combinational digital circuit that performs arithmetic and logical operations based on a 3-bit operation-select input.

This project was developed as a beginner-level **RTL Design and Verification** project to practice Verilog, combinational logic, testbench development, simulation, and waveform analysis.

---

## 🎯 Objectives

* Understand combinational RTL design.
* Implement an ALU using Verilog HDL.
* Practice `always @(*)` and `case` statements.
* Handle arithmetic operations and carry generation.
* Implement a Zero flag.
* Develop a Verilog testbench.
* Perform simulation and waveform analysis using GTKWave.
* Practice both directed and random testing.

---

## 🏗️ ALU Block

```text
        A[3:0] ─────────┐
                         │
                         ▼
                     ┌─────────┐
        B[3:0] ─────►│  4-bit  │──────► Y[3:0]
                     │   ALU   │
 Operation[2:0] ───►│         │
                     └─────────┘
                         │    │
                         ▼    ▼
                      Carry  Zero
```

---

## ⚙️ Inputs and Outputs

| Signal      | Direction | Width | Description                          |
| ----------- | --------- | ----: | ------------------------------------ |
| `A`         | Input     | 4-bit | First operand                        |
| `B`         | Input     | 4-bit | Second operand                       |
| `Operation` | Input     | 3-bit | Selects ALU operation                |
| `Y`         | Output    | 4-bit | ALU result                           |
| `Carry`     | Output    | 1-bit | Carry generated during addition      |
| `zero`      | Output    | 1-bit | Indicates whether the result is zero |

---

## 🔢 Supported Operations

| Operation Code | Operation | Description |
| -------------- | --------- | ----------- |
| `000`          | ADD       | `A + B`     |
| `001`          | SUB       | `A - B`     |
| `010`          | AND       | `A & B`     |
| `011`          | OR        | `A \| B`    |
| `100`          | XOR       | `A ^ B`     |
| `101`          | NOT       | `~A`        |
| `110`          | Increment | `A + 1`     |
| `111`          | Decrement | `A - 1`     |

---

## 🚩 Flags

### Carry Flag

The Carry flag is generated during the addition operation.

For example:

```text
A = 1111
B = 0011

  1111
+ 0011
------
1 0010
↑
Carry
```

Therefore:

```text
Y     = 0010
Carry = 1
```

For the other operations, Carry is set to `0` in the current implementation.

### Zero Flag

The Zero flag indicates whether the ALU output is zero.

```text
Y = 0000 → Zero = 1
Y ≠ 0000 → Zero = 0
```

---

## 🧪 Verification

A Verilog testbench was created to verify the ALU.

The testbench includes:

* Directed test cases for all 8 operations.
* Addition cases with and without carry.
* Subtraction cases.
* Cases that generate a zero result.
* VCD waveform generation.
* `$monitor` for observing simulation results.
* Random input testing.

### Example Test Case

```text
A = 1001
B = 0011
Operation = ADD
```

Expected:

```text
Y     = 1100
Carry = 0
Zero  = 0
```

Another carry test:

```text
A = 1111
B = 0011
Operation = ADD
```

Expected:

```text
Y     = 0010
Carry = 1
Zero  = 0
```

---

## 🔬 Simulation

The project can be simulated using tools such as **Icarus Verilog**.

Example compilation:

```bash
iverilog -o alu_sim alu_4bit.v tb_alu_4bit.v
```

Run the simulation:

```bash
vvp alu_sim
```

The testbench generates:

```text
alu_4bit.vcd
```

The VCD file can then be opened using **GTKWave** to analyze the waveforms.

---

## 📊 Waveform Verification

The following signals can be observed in GTKWave:

```text
A
B
Operation
Y
Carry
zero
```

The waveform can be used to verify that the ALU output changes correctly whenever the inputs or operation select change.

---

## 📁 Project Structure

```text
4-bit-ALU/
│
├── alu_4bit.v
├── tb_alu_4bit.v
├── alu_4bit.vcd
└── README.md
```

---

## 🛠️ Technologies Used

* **Verilog HDL**
* **Icarus Verilog**
* **GTKWave**
* **Git/GitHub**

---

## 📚 Concepts Practiced

* Combinational logic
* Verilog modules
* `always @(*)`
* `case` statements
* Arithmetic operators
* Bitwise operators
* Parameters
* Carry generation
* Zero detection
* Testbench development
* `$monitor`
* `$dumpfile`
* `$dumpvars`
* Random testing
* Simulation and waveform debugging

---

## 🚀 Future Improvements

Possible improvements for future versions:

* Add additional flags such as Negative and Overflow.
* Create a self-checking testbench.
* Increase ALU width from 4-bit to 8-bit or 16-bit.
* Add constrained-random testing.
* Develop a SystemVerilog testbench.
* Add functional coverage.
* Verify the ALU using SystemVerilog assertions.

---

## 👨‍💻 Author

**Krushna Patil**

This project is part of my learning journey toward **RTL Design and Design Verification using Verilog/SystemVerilog**.

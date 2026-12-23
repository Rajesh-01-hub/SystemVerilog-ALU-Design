# ⚡ 4-bit ALU Design & Verification | SystemVerilog Layered Testbench

<p align="center">
  <img src="https://img.shields.io/badge/Language-SystemVerilog-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Focus-RTL_Design-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Focus-Verification-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Simulator-QuestaSim_10.7c-purple?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge" />
</p>

<p align="center">   <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=22&duration=3000&pause=1000&color=00E5A8&center=true&vCenter=true&width=750&lines=Exploring+SystemVerilog+Verification;Building+OOP-Based+Testbenches;Generator+%7C+Driver+%7C+Monitor+%7C+Scoreboard;Learning+Constrained-Random+Verification;Building+Towards+UVM" alt="Typing SVG" /> </p>

<p align="center">   <b>Designing RTL. Building Layered Testbenches. Randomizing Stimulus. Verifying Every Operation.</b> </p>

<p align="center">
  <b>Designing RTL. Building Layered Testbenches. Randomizing Stimulus. Verifying Every Operation.</b>
</p>

<p align="center">
  A hands-on SystemVerilog project implementing a 4-bit combinational Arithmetic Logic Unit (ALU) and verifying it with a modular, OOP-based, self-checking layered testbench.
</p>

---

## 👋 About This Project

Welcome to my **SystemVerilog 4-bit ALU Design & Verification** repository!

This project bridges the gap between basic directed testbenches and structured verification environments used in the **VLSI Design and Verification** industry.

Rather than testing the DUT with hardcoded input values inside a single file, this repository separates stimulus generation, driving, monitoring, reference modeling, and result checking into reusable SystemVerilog classes communicating through mailboxes and a virtual interface.

### 🎯 Project Goals

- Design a clean, combinational **4-bit ALU (`alu_4`)** in SystemVerilog supporting 8 arithmetic, logical, and parity operations.
- Build a **layered OOP testbench** using classes, inheritance, parameterized transactions, and virtual interfaces.
- Use **cyclic-random stimulus (`randc`)** across all 8 opcodes for thorough operation coverage.
- Separate interface signal access with **modports** (`DRV` and `MON`).
- Implement a **self-checking scoreboard** with an integrated reference model.
- Automate compilation and simulation using a **QuestaSim `.do` script**.

---

## 📊 Verification Summary

| Metric | Result |
|---|---:|
| DUT Module | `alu_4` (4-bit Combinational ALU) |
| Supported Operations | 8 (`sel = 0` to `7`) |
| Randomized Operand Sets (`num_trans`) | 5 |
| Total Transactions Verified | 40 (5 × 8 opcodes) |
| Passed | 40 |
| Failed | 0 |
| Compile Errors / Warnings | 0 / 0 |
| Simulation Time | 80 ns |

**Verification Pass Rate: 40/40**

`████████████████████████████████████████` 100%

*(Based on the recorded QuestaSim-64 10.7c simulation run in `transcript`.)*

---

## ⚙️ ALU Design Specification (`alu_4`)

### Interface Ports

| Port | Direction | Width | Description |
|---|:---:|:---:|---|
| `a` | Input | 4-bit (`[3:0]`) | First operand |
| `b` | Input | 4-bit (`[3:0]`) | Second operand |
| `sel` | Input | 3-bit (`[2:0]`) | Operation select |
| `y` | Output | 4-bit (`[3:0]`) | Lower 4 bits of operation result (`y_0[3:0]`) |
| `zero` | Output | 1-bit | Asserted high when `y == 4'b0000` |
| `overflow` | Output | 1-bit | Carry/borrow flag (`y_0[4]`) for ADD and SUB operations |

### Supported Operations

| `sel` | Operation | Expression | Flags Affected |
|:---:|---|---|---|
| `3'd0` | Addition | `y_0 = a + b` | `zero`, `overflow = y_0[4]` |
| `3'd1` | Subtraction | `y_0 = a - b` | `zero`, `overflow = y_0[4]` |
| `3'd2` | Bitwise AND | `y_0 = a & b` | `zero` |
| `3'd3` | Bitwise OR | `y_0 = a \| b` | `zero` |
| `3'd4` | Bitwise XOR | `y_0 = a ^ b` | `zero` |
| `3'd5` | Bitwise XNOR | `y_0 = ~(a ^ b)` | `zero` |
| `3'd6` | Division | `y_0 = (b != 0) ? a / b : 5'd0` | `zero` (divide-by-zero protected) |
| `3'd7` | Parity Comparison | `y_0 = ((^a) == (^b)) ? 5'd1 : 5'd0` | `zero` (`1` if equal parity, else `0`) |

---

## 🏗️ Testbench Architecture

```text
+-------------------------------------------------------------------+
|                             tb_top                                |
|                                                                   |
|  +-------------------------------------------+                    |
|  |                test (program)             |                    |
|  |                                           |                    |
|  |  +-----------+    mb_x    +-----------+   |   al_if (DRV)      |
|  |  | Generator | ---------> |  Driver   | --+--------------+     |
|  |  +-----------+            +-----------+   |              v     |
|  |                                           |        +---------+ |
|  |  +------------+   mb_z    +-----------+   |        |  alu_4  | |
|  |  | Scoreboard | <-------- |  Monitor  | <-+--------+  (DUT)  | |
|  |  | + RefModel |           +-----------+   |  (MON) +---------+ |
|  |  +------------+                           |                    |
|  +-------------------------------------------+                    |
+-------------------------------------------------------------------+
```

**Data Flow:** `Test → (Transaction) GEN → DRV → IF → DUT → IF → MON → SCB (Checker ← Reference Model)`

---

## 📁 Repository Files

Click on any file to inspect its implementation.

| File | Type | Description |
|---|:---:|---|
| [alu.sv](./alu.sv) | RTL (DUT) | 4-bit combinational ALU module (`alu_4`) with 8 operations, `zero`, and `overflow` flags |
| [interface.sv](./interface.sv) | Interface | SystemVerilog interface `al_if` with `DRV` and `MON` modports |
| [transaction.sv](./transaction.sv) | TB Class | Parameterized `basic_transaction #(w, s)` and derived `transaction` class with `randc` inputs and virtual `display()` |
| [generator.sv](./generator.sv) | TB Class | Generates `num` randomized `(a, b)` pairs and sweeps all 8 opcodes (`sel = 0..7`) into mailbox `mb_x` |
| [driver.sv](./driver.sv) | TB Class | Pulls transactions from `mb_x` and drives DUT signals through `virtual al_if.DRV` |
| [monitor.sv](./monitor.sv) | TB Class | Samples DUT inputs and outputs via `virtual al_if.MON` and forwards them to mailbox `mb_z` |
| [scoreboard.sv](./scoreboard.sv) | TB Class | Receives monitored transactions, computes expected output via `y_r()`, and logs pass/fail counts |
| [tb_pkg.sv](./tb_pkg.sv) | Package | Bundles all verification class files into `tb_pkg` |
| [test.sv](./test.sv) | Program | Instantiates mailboxes and components, then launches `gen`, `drv`, `mon`, and `scb` concurrently using `fork...join` |
| [alu_tb_1.sv](./alu_tb_1.sv) | Top | Top-level module `tb_top` connecting `al_if`, `alu_4`, and `test(vif, 5)` |
| [run_d.do](./run_d.do) | Script | QuestaSim/ModelSim compilation and simulation script |

---

## 🧠 SystemVerilog Concepts Covered

### 1. RTL Design
- Combinational logic modeling with `always_comb`
- `case` statement decoding with default assignments to prevent unintended latches
- Arithmetic overflow/borrow capture using extended 5-bit intermediate signal (`y_0`)
- Safe division handling when divisor `b == 0`
- Reduction XOR (`^a`, `^b`) for even/odd parity comparison

### 2. Interfaces & Connectivity
- SystemVerilog `interface` encapsulation (`al_if`)
- Directional access control using `modport` (`DRV` and `MON`)
- Connecting class-based components to RTL using `virtual interface`

### 3. OOP & Transaction Modeling
- Parameterized base class (`basic_transaction #(parameter w=4, s=3)`)
- Class inheritance (`transaction extends basic_transaction`) and `super.new()`
- Polymorphism with `virtual function void display(...)`
- Cyclic-random stimulus generation using `randc` and `randomize()`

### 4. Verification Environment & Simulation
- Inter-process communication using parameterized `mailbox #(transaction)`
- Concurrent thread execution with `fork...join`
- Package organization (`tb_pkg`) for modular compilation
- Reference modeling and automated output checking in the scoreboard

---

## 🛠️ Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| SystemVerilog (IEEE 1800) | RTL Design and Layered OOP Testbench |
| QuestaSim-64 10.7c | Compilation, Optimization, and Simulation |
| TCL / `.do` Script | Automated Compile & Run Flow (`run_d.do`) |
| Git & GitHub | Version Control and Portfolio Documentation |

---

## ▶️ How to Run the Simulation

### Using QuestaSim / ModelSim (`run_d.do`)

```tcl
do run_d.do
```

### Manual Commands

```bash
vlib work
vlog -sv +incdir+. alu.sv interface.sv tb_pkg.sv test.sv alu_tb_1.sv
vsim -c work.tb_top -do "run -all; quit -f"
```

---

## 🔬 Design & Verification Workflow

I followed a structured hardware verification flow to build this project:

1. **Understand:** Define the 4-bit ALU specification, 8 opcodes, and status flags.
2. **Design:** Implement synthesizable combinational logic in `alu.sv`.
3. **Encapsulate:** Create `al_if` with separate `DRV` and `MON` modports.
4. **Model Transactions:** Define reusable parameterized and derived transaction classes.
5. **Build Components:** Implement `generator`, `driver`, `monitor`, and `scoreboard` inside `tb_pkg`.
6. **Integrate:** Wire `al_if`, `alu_4`, and `test` together in `tb_top`.
7. **Simulate & Check:** Run with QuestaSim via `run_d.do` and inspect scoreboard results.
8. **Document:** Publish clean RTL, testbench files, and documentation on GitHub.

---

## 🚀 Future Enhancements

Planned improvements to take this verification environment further:

- Extend the scoreboard checker to verify `zero` and `overflow` flags in addition to `y`.
- Add clean simulation termination / synchronization (e.g., events or `fork...join_any`) alongside the `forever` loops so the final summary prints deterministically.
- Clone transactions in `generator.sv` before putting into the mailbox to avoid shared-handle aliasing across loop iterations.
- Add **constrained-random tests** targeting corner cases (e.g., `b == 0` division, max overflow `4'hF + 4'hF`, equal operands for subtraction).
- Add **functional coverage** (`covergroup`) for opcodes, operand boundaries, and flags.
- Add **SystemVerilog Assertions (SVA)** for flag correctness and divide-by-zero behavior.
- Migrate the layered architecture to a full **UVM testbench**.

---

## 📚 Learning Resources

- [IEEE – SystemVerilog Standard (1800)](https://standards.ieee.org/ieee/1800/7743/)
- [Verification Academy](https://verificationacademy.com/)
- [HDLBits – Verilog Practice](https://hdlbits.01xz.net/wiki/Main_Page)
- [ASIC World – Verilog & SystemVerilog Tutorials](https://www.asic-world.com/verilog/index.html)

---

## 💡 My Commitment

Verification is not just about checking whether a design compiles.

It is about modeling behavior cleanly, generating meaningful stimulus, separating concerns across components, catching edge cases early, and documenting every result clearly.

**Design Clean. Verify Thoroughly. Debug Methodically. Keep Improving.**

---

## 🤝 Connect & Collaborate

I welcome suggestions, feedback, discussions, and technical corrections from fellow students, RTL engineers, verification engineers, and VLSI enthusiasts.

If you find this project useful:

⭐ Star this repository to support my learning journey.

🍴 Fork it to experiment with assertions, coverage, or UVM.

💬 Open an issue or share suggestions to improve the design or testbench.

📢 Share the repository with other aspiring VLSI engineers.

---

<p align="center">
  <b>Thanks for visiting my SystemVerilog ALU Design & Verification repository!</b>
  <br/>
  <i>Learning today. Verifying tomorrow. Building reliable hardware.</i>
</p>

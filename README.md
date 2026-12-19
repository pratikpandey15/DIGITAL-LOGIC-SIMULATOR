<h1 align="center">Digital Logic Simulator</h1>

<p align="center">
  <strong>A structured Verilog library of digital logic, arithmetic, sequential, FSM, and memory modules, each with a testbench, automated PASS/FAIL checks, and VCD waveform output</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-F72585?style=for-the-badge" alt="Verilog" />
  <img src="https://img.shields.io/badge/Simulation-Icarus%20Verilog-00B4D8?style=for-the-badge" alt="Icarus Verilog" />
  <img src="https://img.shields.io/badge/Waveforms-GTKWave-7209B7?style=for-the-badge" alt="GTKWave" />
  <img src="https://img.shields.io/badge/Automation-Python-FF9E00?style=for-the-badge" alt="Python" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="MIT License" />
</p>

<p align="center">
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-design-flow">Design Flow</a> •
  <a href="#-supported-modules">Modules</a> •
  <a href="#-running-simulations">Simulations</a> •
  <a href="#-automated-testing">Testing</a> •
  <a href="#-roadmap">Roadmap</a>
</p>

---

## 📌 Table of Contents

- [Overview](#-overview)
- [Highlights](#-highlights)
- [Design Flow](#-design-flow)
- [Supported Modules](#-supported-modules)
- [Repository Structure](#-repository-structure)
- [Quick Start](#-quick-start)
- [Installation](#-installation)
- [Running Simulations](#-running-simulations)
- [Automated Testing](#-automated-testing)
- [Waveform Analysis](#-waveform-analysis)
- [Verification Philosophy](#-verification-philosophy)
- [Learning Outcomes](#-learning-outcomes)
- [Limitations](#-limitations)
- [Roadmap](#-roadmap)
- [License](#-license)

---

## 🔍 Overview

This repository is a structured reference for learning how digital systems are described in Verilog and checked through simulation. Each module lives in its own file, has a matching testbench, and produces a waveform that can be inspected in GTKWave.

The project follows a standard engineering flow: design the circuit, write the RTL, drive it with stimulus from a testbench, simulate, dump a VCD, and analyze the result. The goal is to make each step visible and repeatable, so the code is useful for coursework, interview preparation, and portfolio review.

---

## ✨ Highlights

- **Logic gates**: AND, OR, NOT, NAND, NOR, XOR, XNOR, and buffer
- **Combinational circuits**: adders, subtractors, multiplexers, demultiplexers, decoders, encoders, and comparators
- **Arithmetic circuits**: ripple-carry adder, adder/subtractor, ALU, incrementer, and decrementer
- **Sequential circuits**: D, SR, JK, and T flip-flops, registers, shift registers, binary and special counters
- **FSM designs**: traffic light controller, sequence detector, vending machine, and pedestrian controller
- **Memory structures**: RAM, ROM, register file, and synchronous FIFO
- **Automation**: Python runners, a Makefile, and a report generator
- **Waveform export**: VCD files for every testbench
- **Documentation**: notes on digital logic concepts and the architecture

---

## 🔄 Design Flow

```text
Digital Circuit
      │
      ▼
RTL / Verilog Design   ──►  src/
      │
      ▼
Testbench Stimulus     ──►  testbench/
      │
      ▼
Icarus Verilog         ──►  build/   (compiled simulation)
      │
      ▼
VCD Waveform           ──►  waveforms/
      │
      ▼
GTKWave Analysis       ──►  Verification and debugging
      │
      ▼
PASS / FAIL Report     ──►  results/
```

The repository follows **DESIGN → SIMULATE → VERIFY → ANALYZE**. Each testbench applies real stimulus, checks the outputs, and reports PASS or FAIL. No result is hard-coded.

---

## 🧩 Supported Modules

| Category | Modules | HDL | Testbench | Waveform |
|---|---|:---:|:---:|:---:|
| **Gates** | AND, OR, NOT, NAND, NOR, XOR, XNOR, Buffer | Verilog | ✅ | ✅ |
| **Combinational** | Half adder, full adder, half subtractor, full subtractor | Verilog | ✅ | ✅ |
| **Combinational** | 2:1 mux, 4:1 mux, 1:2 demux, 2:4 decoder, 3:8 decoder, 4:2 encoder, priority encoder | Verilog | ✅ | ✅ |
| **Combinational** | 4-bit comparator | Verilog | ✅ | ✅ |
| **Arithmetic** | Ripple-carry adder, adder/subtractor, ALU, incrementer, decrementer | Verilog | ✅ | ✅ |
| **Sequential** | D, SR, JK, and T flip-flops, register, shift register, counters, ring counter, Johnson counter | Verilog | ✅ | ✅ |
| **FSM** | Traffic light controller, sequence detector, vending machine, pedestrian controller | Verilog | ✅ | ✅ |
| **Memory** | RAM, ROM, register file, synchronous FIFO | Verilog | ✅ | ✅ |

---

## 📁 Repository Structure

```text
.
├── src/                      # Synthesizable RTL modules
│   ├── gates/
│   ├── combinational/
│   ├── arithmetic/
│   ├── sequential/
│   ├── fsm/
│   └── memory/
├── testbench/                # Testbenches, one per module
│   ├── gates/
│   ├── combinational/
│   ├── arithmetic/
│   ├── sequential/
│   ├── fsm/
│   └── memory/
├── scripts/
│   ├── run_simulation.py     # Compile and run a single testbench
│   ├── run_all_tests.py      # Run the full suite
│   └── generate_report.py    # Build a PASS/FAIL summary
├── docs/
│   ├── architecture.md
│   ├── digital_logic_notes.md
│   └── images/               # Waveform screenshots and captures
├── build/                    # Compiled simulation binaries
├── simulations/              # Execution metadata and logs
├── waveforms/                # Generated VCD files
├── results/                  # PASS/FAIL summaries
├── Makefile
├── requirements.txt
├── .vscode/
├── .gitignore
├── LICENSE
└── README.md
```

---

## 🚀 Quick Start

```bash
# 1. Install the simulator and waveform viewer (Ubuntu / Debian)
sudo apt update
sudo apt install iverilog gtkwave

# 2. Run the full test suite
python scripts/run_all_tests.py

# 3. Open a generated waveform
gtkwave waveforms/full_adder_wave.vcd
```

---

## 🛠️ Installation

### Install Icarus Verilog and GTKWave

| Platform | Command |
|---|---|
| **Ubuntu / Debian** | `sudo apt update && sudo apt install iverilog gtkwave` |
| **Fedora / RHEL** | `sudo dnf install iverilog gtkwave` |
| **macOS (Homebrew)** | `brew install icarus-verilog gtkwave` |
| **Windows** | Use winget, MSYS2, or a Windows build of Icarus Verilog |

### Check the tools

```bash
git --version
iverilog -V
python --version
```

---

## ▶️ Running Simulations

Compile and run a single design by hand. This example uses the full adder, which depends on the half adder:

```bash
iverilog -g2012 -o build/full_adder_sim \
  src/combinational/half_adder.v \
  src/combinational/full_adder.v \
  testbench/combinational/full_adder_tb.v

vvp build/full_adder_sim
```

Open the waveform:

```bash
gtkwave full_adder_wave.vcd
```

> The VCD file is written by the testbench in the directory where `vvp` runs. Move or copy it into `waveforms/` if you want to keep the repository tidy.

---

## ✅ Automated Testing

Run every testbench:

```bash
python scripts/run_all_tests.py
python scripts/generate_report.py
```

Or use the Makefile:

```bash
make test                # full suite
make test-gates
make test-combinational
make test-arithmetic
make test-sequential
make test-fsm
make test-memory
```

---

## 📈 Waveform Analysis

Open any generated VCD file in GTKWave and check:

| Behavior | What to look for |
|---|---|
| Clock and reset | Edges line up with the testbench, and reset clears state |
| Combinational logic | Outputs change right after inputs, with no unexpected glitches in the stable window |
| Sequential logic | Outputs change only on the active clock edge |
| FSM | State transitions follow the designed state diagram |
| Memory | Writes store data, and reads return it on the expected cycle |

Waveform screenshots can be saved to `docs/images/` for documentation.

---

## 🧠 Verification Philosophy

- **Apply real stimulus.** Each testbench drives inputs through every case that matters, including corner cases.
- **Check the outputs.** Expected values are compared against actual outputs in the testbench.
- **Report honestly.** A testbench prints `PASS` or `FAIL` based on the comparisons. No hard-coded success messages.
- **Inspect the waveform.** Timing and glitch behavior that the code alone cannot show is checked in GTKWave.

### Verification checklist

- [ ] Compile the design without errors
- [ ] Run the testbench and confirm `PASS`
- [ ] Inspect the expected output values and state transitions
- [ ] Open the VCD in GTKWave and check timing
- [ ] Record the result in `results/`

---

## 🎓 Learning Outcomes

- Boolean algebra and logic minimization
- Combinational logic design and analysis
- Sequential logic and clock timing
- Finite-state machine design
- RTL modeling in Verilog
- Testbench development
- Simulation and waveform debugging
- Basic hardware verification methodology

---

## ⚠️ Limitations

- Icarus Verilog and GTKWave are required for full execution.
- Modules are written for teaching clarity and have not been synthesized or tested on FPGA hardware.
- Testbenches cover the listed cases. They are not exhaustive for every input combination.
- Windows setup depends on the Icarus Verilog build you choose.

---

## 🗺️ Roadmap

- [ ] Interactive GUI-based circuit editor
- [ ] Drag-and-drop logic design tools
- [ ] Real-time waveform visualization
- [ ] Larger datapath and microarchitecture examples (for example, a simple CPU)
- [ ] SystemVerilog assertions and functional coverage
- [ ] Import and export of circuit designs

These are planned extensions and are not implemented yet.

---

## 📜 License

This project is licensed under the MIT License. See [`LICENSE`](LICENSE) for details.

---


<p align="center">
  <img src="/assets/1.png" alt="FPGA Sorting Engine" width="100%" />
</p>

<h1 align="center">FPGA Sorting Engine</h1>

<p align="center">
  <img src="https://img.shields.io/badge/HDL-VHDL-blue" alt="VHDL" />
  <img src="https://img.shields.io/badge/FPGA-Cyclone%20IV%20EP4CE6E22C8-orange" alt="FPGA" />
  <img src="https://img.shields.io/badge/Tool-Quartus%20II%2013.1-green" alt="Quartus" />
  <img src="https://img.shields.io/badge/Clock-50%20MHz-lightgrey" alt="Clock" />
</p>

**Computer Architecture Project (2026–2027)**
Faculty of Engineering — Capital University
Computer and Systems Engineering Department

## Table of Contents

- [Team Members](#team-members)
- [Overview](#overview)
- [Main Features](#main-features)
- [How to Use the Board](#how-to-use-the-board)
- [System Architecture](#system-architecture)
- [Repository Structure](#repository-structure)
- [Module Reference](#module-reference)
- [Pin Assignments](#pin-assignments)
- [Setup & Usage](#setup--usage)
- [Notes](#notes)
- [Roadmap](#roadmap)

## Team Members

- Mahmoud Essam
- Karim Arafat
- Youssef Farag

## Overview

FPGA Sorting Engine is a modular VHDL hardware design for the Computer Architecture course, targeting the Altera Cyclone IV (`EP4CE6E22C8`) board. The user enters four 3-bit numbers (0–7) with push buttons. The design stores them, sorts them in ascending order with a hardware Bubble Sort module, and shows the result on a 4-digit multiplexed 7-segment display.

The project also includes:

- A **history memory** that keeps the results of the **last 5 sort operations**. You can review them with a dedicated button, and LEDs show which operation you are viewing.
- A **buzzer** that gives a short 2 kHz beep (60 ms) on every accepted press of the confirm button (`btn_3`).

## Main Features

- 3-bit number entry (`0`–`7`) with three active-low push buttons (`btn_0`, `btn_1`, `btn_2`).
- A confirm/reset button (`btn_3`) that stores each digit, starts the sort, and restarts the cycle.
- Button conditioning: 2-FF synchronizer, counter-based debouncer, and edge detector. Each press produces a single 1-clock pulse.
- A simple status-driven controller (`status` 0 to 4) with no complex FSM.
- A hardware **Bubble Sort** module with a standard interface (`en`, `in_0..in_3`, `out_0..out_3`, `done`).
- A **history memory** (`history_memory.vhd`) that works like a shift stack and holds the last 5 sorted results.
- A **memory button** (`btn_mem`) to cycle through past operations. Normal inputs are ignored while you browse.
- **LED indicators** (`led[3:0]`) that show the number of the operation being viewed, in binary and active-low.
- A **buzzer driver** (`buzzer.vhd`) for audible feedback (2 kHz, 60 ms) on `btn_3` presses.
- A time-multiplexed 4-digit common-anode 7-segment display driver (250 Hz refresh at 50 MHz).
- Optional parallel debug outputs (`seg_0`–`seg_3`) for waveform verification in Quartus VWF.

## How to Use the Board

| Step | Action | Result |
|------|--------|--------|
| 1 | Press `btn_0` / `btn_1` / `btn_2` | Toggle bit 0 (1), bit 1 (2), bit 2 (4) of the current digit. The value shows live on the active digit. |
| 2 | Press `btn_3` | Confirms the digit and moves to the next (buzzer beeps). |
| 3 | Repeat for 4 digits | After the 4th confirmation, sorting starts automatically. |
| 4 | Sorting finishes (`done = 1`) | The display shows the 4 numbers in ascending order. The result is saved to history. |
| 5 | Press `btn_3` | Clears everything and starts a new cycle. |
| 6 | Press `btn_mem` | Browses history: last op → op 2 → … → op 5 → back to normal view. LEDs show the index. |

> While you view history (`view_idx ≠ 0`), `btn_0`–`btn_3` are ignored.

## System Architecture

```mermaid
flowchart LR
    B[btn_0..btn_3] --> DB[button_debouncer x4]
    BM[btn_mem] --> DBM[button_debouncer]
    DB --> CTRL[Controller<br/>status + data_mem]
    CTRL -->|en| SORT[bubble_sorter]
    SORT -->|sorted_mem, done| CTRL
    SORT -->|save pulse| HIST[history_memory<br/>last 5 results]
    DBM --> VIEW[view_idx]
    VIEW --> HIST
    VIEW --> LED[led 3..0]
    HIST -->|hist_view| MUXSEL[Display select]
    CTRL --> MUXSEL
    MUXSEL --> DISP[display_mux + seven_seg_decoder]
    DB -->|btn_3| BUZ[buzzer]
    DISP --> SEG[segments / T]
    BUZ --> BZ[buz]
```

### Control flow

1. **Input conditioning:** `button_debouncer` is instantiated five times (`btn_0`–`btn_3`, `btn_mem`).
2. **Control process (sequential):** it holds `input_reg`, writes confirmed values to `data_mem(0..3)`, and increments `status`. Values `0..3` mean input mode. Value `4` means sorting and display.
3. **Routing process (combinational):** it asserts `sort_en` when `status = 4`. It selects what each digit shows: live input, stored value, sorted result, or a history entry.
4. **Sorter:** it loads `data_mem` and sorts it. When it finishes it raises `done`.
5. **History:** a rising edge on `sort_done` produces `save_pulse`, which pushes the sorted result into `history_memory`.
6. **Display:** `display_mux` shares one `seven_seg_decoder` across 4 digits.

## Repository Structure

```text
sort_engine/
├── sortingengine.vhd        # Top level: controller, routing, wiring
├── button_debouncer.vhd     # Synchronizer, debounce counter, edge detector
├── bubble_sorter.vhd        # Bubble Sort hardware module
├── history_memory.vhd       # Shift-stack memory of the last N results
├── buzzer.vhd               # Pulse-triggered tone generator
├── display_mux.vhd          # 4-digit time-multiplexing controller
├── seven_seg_decoder.vhd    # Common-anode 7-segment decoder
├── tb_sortingengine.vhd     # Testbench
├── sortingengine.qpf/.qsf   # Quartus project and settings (pins, device)
├── assets/                  # Images used in this README
├── S4_BUZZER_README.txt     # Notes about the buzzer addition (Arabic)
└── README.md
```

## Module Reference

| Module | Purpose | Key parameters / ports |
|--------|---------|------------------------|
| `sortingengine` | Top level, controller and routing | `NUM_COUNT = 4`, `DEBOUNCE_LIMIT`, `MUX_LIMIT`, `HIST_DEPTH = 5` |
| `button_debouncer` | Removes bounce and produces a 1-cycle pulse | generic `DEBOUNCE_MAX` |
| `bubble_sorter` | Ascending Bubble Sort, one compare per clock | `en`, `in_0..3`, `out_0..3`, `done` |
| `history_memory` | Stores the last `DEPTH` sorted results (newest first) | generic `DEPTH`; `save`, `sel`, `count`, `out_0..3` |
| `buzzer` | Active-low buzzer tone for a set time after `trigger` | generics `DEBOUNCE_MAX` (duration), `HALF_PERIOD` (tone) |
| `display_mux` | Cycles digit enables `T` and selects the digit | generic `MUX_MAX` |
| `seven_seg_decoder` | Converts a digit to 7-segment patterns | `digit` → `segments` |

### History memory

- `sel = 0` is the normal view. `sel = 1` is the last operation, `sel = 2` the one before it, and so on up to `DEPTH`.
- On each `save`, entries shift down and the new result goes to position 0. The oldest result drops out when the memory is full.

### Buzzer

- At 50 MHz: `3,000,000` clocks = **60 ms**, and `12,500` clocks per half-cycle = **2 kHz**.
- Holding `btn_3` gives one beep only. Release and press again for another.
- The original buzzer wiring (which also triggered on `btn_mem`) is kept inside `if false generate` and is disabled.

## Pin Assignments

Device: `EP4CE6E22C8`. These match `sortingengine.qsf`.

| Signal | Pin | Signal | Pin |
|--------|-----|--------|-----|
| `clk` | PIN_23 | `segments[0]` | PIN_128 |
| `btn_0` | PIN_88 | `segments[1]` | PIN_121 |
| `btn_1` | PIN_89 | `segments[2]` | PIN_125 |
| `btn_2` | PIN_90 | `segments[3]` | PIN_129 |
| `btn_3` (S4) | PIN_91 | `segments[4]` | PIN_132 |
| `btn_mem` | PIN_25 | `segments[5]` | PIN_126 |
| `led[0]` | PIN_87 | `segments[6]` | PIN_124 |
| `led[1]` | PIN_86 | `T[0]` | PIN_133 |
| `led[2]` | PIN_85 | `T[1]` | PIN_135 |
| `led[3]` | PIN_84 | `T[2]` | PIN_136 |
| `buz` | PIN_110 | `T[3]` | PIN_137 |

## Setup & Usage

### 1. Clone

```bash
git clone https://github.com/maessamx/fpga-sorting-engine.git
cd fpga-sorting-engine
```

### 2. Open in Quartus II

1. Launch **Quartus II 13.1** and open `sortingengine.qpf`.
2. Make sure all `.vhd` files are in the project.
3. The top-level entity is `sortingengine`.

### 3. Functional simulation (VWF / testbench)

1. In `sortingengine.vhd`, use short constants:
   ```vhdl
   constant DEBOUNCE_LIMIT : integer := 1;
   constant MUX_LIMIT      : integer := 2;
   ```
2. Uncomment the debug ports `seg_0`–`seg_3` and the `U_DBG0..U_DBG3` instances.
3. Compile with **Processing → Start Compilation** (`Ctrl + L`). You can also run `tb_sortingengine.vhd`.

### 4. Hardware deployment

1. Restore the real-time constants for 50 MHz. The current defaults are shorter, so choose what suits your board:
   ```vhdl
   constant DEBOUNCE_LIMIT : integer := 500000; -- ~10 ms
   constant MUX_LIMIT      : integer := 50000;  -- ~1 ms per digit
   ```
2. Keep the debug ports `seg_0`–`seg_3` and `U_DBG0..U_DBG3` commented out.
3. Pins are already set in `sortingengine.qsf`. Check them in **Assignments → Pin Planner**.
4. Run **Full Compilation**, then program the generated `.sof` through **Tools → Programmer** (USB-Blaster).

## Notes

- All buttons (`btn_0`–`btn_3`, `btn_mem`), `segments`, and `T` are **active-low**. The `led` outputs are also active-low.
- `.bak` files are editor backups and are not part of the design.
- Compile in Quartus after any change to include the latest buzzer and history logic. Old `.sof` files do not contain them.

## Roadmap

- [x] Bubble Sort module
- [x] History memory (last 5 operations) with LED index
- [x] Buzzer feedback on confirm
- [ ] Selection Sort and Insertion Sort modules with the same interface
- [ ] Execution-cycle counter for algorithm benchmarking
- [ ] Ready-state LED indicators driven by `status`

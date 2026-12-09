<p align="center">
  <img
    src="/assets/1.png"
    alt="FPGA Sorting Engine"
    width="100%"
  />
</p>

## FPGA Sorting Engine

**Computer Architecture Project (2026–2027)**  
Faculty of Engineering — Capital University  
Computer and Systems Engineering Department

## Team Members

- Mahmoud Essam
- Karim Arafat
- Youssef Farag

## Overview

FPGA Sorting Engine is a modular VHDL hardware design developed for the Computer Architecture course (2026–2027) targeting the Altera Cyclone IV (`EP4CE6E22C8`) FPGA board. The system allows the user to enter four 3-bit binary numbers (0–7) using mechanical push buttons, stores them in internal memory, sorts them in ascending order, and displays the result in real time on a 4-digit multiplexed 7-segment display.

The architecture is built around a clean, scalable status-driven controller and independent hardware modules. It serves as a solid foundation for upcoming extensions, including Selection Sort and Insertion Sort modules, execution cycle measurement, buzzer feedback on confirmation, and LED status indicators.

## Main Features

- 3-bit binary number entry (values `0` to `7`) using three active-low push buttons (`btn_0`, `btn_1`, `btn_2`).
- Dedicated confirmation and reset button (`btn_3`) to store each digit, trigger sorting, and restart the cycle.
- Hardware button synchronization, counter-based debouncing, and falling-edge detection for reliable mechanical switch handling.
- Scalable status-driven control flow (`status` from `0` to `4`) without complex state-machine overhead.
- Dedicated hardware Bubble Sort module with a standardized interface (`en`, `in_0..in_3`, `out_0..out_3`, `done`).
- Time-division multiplexed 4-digit Common-Anode 7-segment display driver running at 1 ms per digit (250 Hz refresh rate at 50 MHz).
- Optional parallel 7-segment outputs (`seg_0`–`seg_3`) for simplified waveform verification in Quartus VWF.
- Reserved expansion architecture for Selection Sort, Insertion Sort, execution-time cycle counters, buzzer activation, and ready-state LEDs.

## Hardware & Technologies

- **HDL:** VHDL (IEEE `STD_LOGIC_1164`, `NUMERIC_STD`)
- **FPGA Device:** Altera Cyclone IV (`EP4CE6E22C8`) — 50 MHz Clock
- **IDE & Synthesis:** Quartus II 13.1 (Web Edition)
- **Simulation:** ModelSim-Altera / Quartus University Program VWF
- **Peripherals:** 4 Active-Low Push Buttons, 4-Digit Common-Anode 7-Segment Display

## Repository Structure

```text
sortingengine/
├── sortingengine.vhd        # Top-level entity (controller, memory, wiring)
│── button_debouncer.vhd     # 2-FF synchronizer, debounce counter & edge detector
│── bubble_sorter.vhd        # Hardware Bubble Sort module (standardized port)
│── display_mux.vhd          # 4-digit time-multiplexing display controller
│── seven_seg_decoder.vhd    # Common-Anode 7-segment decoder (0–9)
└── README.md
```

## Project Organization

The design follows a **modular, top-down hardware architecture** where each hardware responsibility is isolated in its own VHDL entity:

1. **Input Conditioning (`button_debouncer.vhd`):** Instantiated four times for `btn_0` through `btn_3`. Eliminates metastability and mechanical bounce, producing a single clean 1-clock-cycle pulse per press.
2. **Central Control & Memory (`sortingengine.vhd`):** Uses two clear processes:
   - **Control Process (Sequential):** Manages `input_reg`, writes confirmed values into `data_mem(0..3)`, and increments `status` (`0..3` for input, `4` for sorting/display).
   - **Routing Process (Combinational):** Asserts `sort_en` when `status = 4` and selects whether each digit displays the live input, stored memory, or sorted output.
3. **Sorting Engine (`bubble_sorter.vhd`):** Activates automatically when `en = '1'`, loads `data_mem`, performs ascending Bubble Sort, and raises `done = '1'` upon completion. Future sorters (`selection_sorter.vhd`, `insertion_sorter.vhd`) will share this exact port interface for direct comparison.
4. **Display Subsystem (`display_mux.vhd` + `seven_seg_decoder.vhd`):** Shares a single 7-segment decoder across all four digits by cycling active-low digit-enable signals (`T(3 downto 0)`).

## Setup & Usage

### 1. Clone the Repository

```bash
git clone https://github.com/maessamx/fpga-sorting-engine.git
cd sortingengine
```

### 2. Open in Quartus II

1. Launch **Quartus II 13.1** and open `sortingengine.qpf`.
2. Ensure all `.vhd` files inside project are added to the project.
3. Right-click `sortingengine.vhd` and select **Set as Top-Level Entity**.

### 3. Functional Simulation (VWF)

1. In `sortingengine.vhd`, set the simulation constants:
   ```vhdl
   constant DEBOUNCE_LIMIT : integer := 1;
   constant MUX_LIMIT      : integer := 2;
   ```
2. Keep the temporary debug ports (`seg_0`–`seg_3`) uncommented to inspect all four displays in parallel.
3. Run **Processing -> Start Compilation** (`Ctrl + L`).

### 4. Hardware Deployment (Cyclone IV EP4CE6E22C8)

1. In `sortingengine.vhd`, restore the real-time 50 MHz constants:
   ```vhdl
   constant DEBOUNCE_LIMIT : integer := 500000; -- ~10 ms
   constant MUX_LIMIT      : integer := 50000;  -- ~1 ms per digit
   ```
2. Comment out the temporary debug ports (`seg_0`–`seg_3`) and their `U_DBG0..U_DBG3` instances.
3. Assign `clk`, `btn_0..btn_3`, `segments(6 downto 0)`, and `T(3 downto 0)` in **Assignments -> Pin Planner**.
4. Run **Full Compilation** and upload the generated `.sof` file to the FPGA via **Tools -> Programmer** (USB-Blaster).

## Notes

- All push buttons (`btn_0`–`btn_3`), segment lines (`segments`), and digit-enable lines (`T`) are designed as **Active-Low** to match the default `EP4CE6E22C8` development board hardware.
- Button-to-bit mapping during input mode: `btn_0` toggles Bit 0 (`1`), `btn_1` toggles Bit 1 (`2`), `btn_2` toggles Bit 2 (`4`), and `btn_3` confirms the digit or resets the system after sorting completes.
- Planned Phase 2 upgrades include integrating `selection_sorter.vhd`, `insertion_sorter.vhd`, an execution-cycle timer for algorithm benchmarking, a `buzzer_driver.vhd` module triggered by `btn_3`, and ready-state LED indicators driven by `status`.

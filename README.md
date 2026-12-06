# Loadable Down-Counter Timer (Verilog)

Parameterized down-counting timer with load, enable and a one-cycle timeout pulse.

<p align="center"><img src="timer.svg" alt="Synthesized schematic" width="85%"></p>

## Features
- `WIDTH` parameter (default 32-bit)
- Synchronous load of `load_value`
- Counts down while `enable` is high and stops at zero
- `timeout` pulses for one clock when the count reaches zero

## Interface
| Signal | Dir | Width | Description |
|---|---|---|---|
| `clk` | in | 1 | System clock |
| `rst_n` | in | 1 | Active-low reset |
| `enable` | in | 1 | Count enable |
| `load` | in | 1 | Load `load_value` |
| `load_value` | in | WIDTH | Start value |
| `timeout` | out | 1 | One-cycle pulse at terminal count |
| `count` | out | WIDTH | Current count |

## Verification
Directed SystemVerilog testbench covering load, count-down, enable gating and the timeout pulse.

## How to run
```bash
verilator --binary --timing --top-module timer_tb -Wno-fatal timer.v timer_tb.sv
./obj_dir/Vtimer_tb
gtkwave timer_tb.vcd
```

## Files
```
timer.svg
timer.v
timer_tb.sv
```

## Tools
Verilog / SystemVerilog · Verilator · Icarus Verilog · Yosys · GTKWave

---
Author: **Varun Prasad S** · [GitHub](https://github.com/VarunPrasad07) · [LinkedIn](https://www.linkedin.com/in/varunprasad07/)

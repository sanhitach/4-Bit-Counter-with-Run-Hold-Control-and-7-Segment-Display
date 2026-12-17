# 4-Bit Counter with Run/Hold Control and 7-Segment Display

Synchronous 4-bit counter in Verilog with a hexadecimal 7-segment decoder and a self-checking testbench.

## Features
- **Run** (`run = 1`): increments on each rising clock edge
- **Hold** (`run = 0`): retains the current value
- **Reset**: synchronous, active-high, clears the count to `0000`
- **Wrap-around**: `1111 → 0000`
- **Display**: `0`–`F`, common-cathode, active-high

## Interface
| Signal  | Direction | Width | Description |
|---------|-----------|-------|-------------|
| `clk`   | input     | 1 | Clock |
| `reset` | input     | 1 | Synchronous reset |
| `run`   | input     | 1 | 1 = count, 0 = hold |
| `count` | output    | 4 | Counter value |
| `seg`   | output    | 7 | Segments `{a,b,c,d,e,f,g}` |

## Architecture
```mermaid
flowchart LR
    C[count register] --> I[+1 incrementer]
    I --> M{2:1 MUX}
    C --> M
    R([run]) --> M
    M --> C
    C --> D[7-segment decoder] --> S([seg])
```

### FSM
```mermaid
stateDiagram-v2
    [*] --> HOLD: reset
    HOLD --> RUN: run = 1
    RUN --> HOLD: run = 0
    RUN --> RUN: run = 1
    HOLD --> HOLD: run = 0
```
The state register mirrors `run`; the next count is selected by `run` directly through the multiplexer.

## Repository Structure
```
├── src/
│   ├── counter_fsm.v          # Top module
│   └── seven_seg_decoder.v    # Hex to 7-segment decoder
├── tb/
│   └── tb_counter_fsm.v       # Testbench
├── docs/                      # Waveform and simulation log
└── Makefile
```

## Getting Started
Requires [Icarus Verilog](https://steveicarus.github.io/iverilog/); GTKWave is optional.

```bash
make sim     # compile and run the testbench
make wave    # open the waveform in GTKWave
make clean
```

## Verification
| Test | Expected | Result |
|------|----------|--------|
| Reset | `0000` | Pass |
| Run, 5 cycles | `0101` | Pass |
| Hold, 3 cycles | `0101` | Pass |
| Resume, 1 cycle | `0110` | Pass |
| Wrap-around, 16 cycles from reset | `0000` | Pass |

Full log: [`docs/simulation_output.txt`](docs/simulation_output.txt)

![Waveform](docs/waveform.png)

## Team
Sakshi Mone · Saba Najam · Shahil Navalur · Sanhita Chettipilli

*UE25CS251 – Digital Logic Computer Design, B.Tech CSE, Semester III*

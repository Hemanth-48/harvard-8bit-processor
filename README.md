# 8-bit Harvard Architecture Processor (Verilog HDL)

A single-core, single-cycle 8-bit processor with separate instruction and data memories, written in Verilog HDL. The design was simulated with a testbench, synthesised with Cadence Genus (45 nm library) and taken through physical design in Cadence Innovus, as part of a course project at IIITDM Kurnool.

> **Status note.** The simulation, synthesis and layout results quoted below come from the original project report (`docs/`) and were produced with the RTL *before* the corrections listed in [`MODIFICATION_REPORT.md`](MODIFICATION_REPORT.md). The corrected RTL has **not** been re-simulated or re-synthesised yet.

## 1. Objectives
Taken from the project specification (`docs/Harvard_8_bit_processor_design_spec.pdf`):

- 32 × 8-bit register file, 256 × 8-bit data memory, 64 × 32-bit instruction memory, 6-bit program counter, 32-bit instructions.
- 8-bit unsigned fixed-point ALU: carry-lookahead add/subtract (KGP blocks, recursive doubling), Wallace-tree multiplier, logarithmic left/right logical shifters, logic unit (NOT, AND/OR family, XOR/XNOR), plus a divider.
- Load/store unit and the instruction set in Table 1 of the specification.
- Assigned variant (serial no. 10): fixed-point unsigned **a³ + b³**.

## 2. System architecture

![8-bit Harvard processor architecture](docs/images/harvard_architecture.png)

*Figure: 8-bit Harvard processor architecture (Figure 2 of the project specification).*

The same structure, as implemented in the RTL, with the module and signal names used in `rtl/`:

```mermaid
flowchart LR
    TB["ip_32 / write_en<br/>(program load port)"] --> IM
    subgraph FETCH["fetch"]
        PC["6-bit PC / write counter"] --> IM["Instruction memory<br/>64 x 32"]
    end
    IM -->|instr_out| DEC["decode"]
    DEC -->|read_ad1 / read_ad2| RF["register2<br/>32 x 8 register file"]
    RF -->|A, B| ALU["alu<br/>(add, sub, neg, mul, div,<br/>logic, shifts)"]
    IM -->|instr_out| ALU
    ALU -->|alu_out 16-bit| WB["write_back"]
    RF -->|A| WB
    IM -->|instr_out| WB
    WB -->|write enables / data / addr| RF
    WB <--> DM["data_memory<br/>256 x 8"]
```

## 3. Folder structure

```
.
├── rtl/
│   ├── top_module.v              # top level; `include`s every module file below (synthesis script reads only this)
│   └── <module>.v                # one file per module: fetch, decode, register2, alu, write_back, data_memory,
│                                 #   recursive_cla, recursive_cla_subtractor, wallace_tree, csa_1..csa_4, cla_16bit,
│                                 #   half_adder, full_adder, mux*_to_1, shifters, divider (stage, non_restor_divi_algor), logic gates ...
├── tb/
│   └── top_module_tb.v           # top-level testbench
├── synth/
│   └── script.tcl                # Cadence Genus synthesis script
├── docs/
│   ├── images/harvard_architecture.png               # architecture figure used in this README
│   ├── Harvard_8_bit_processor_design_spec.pdf       # assignment specification
│   └── 124ec0022_harvard_processor_report.pdf        # project report (results, screenshots)
├── MODIFICATION_REPORT.md        # every correction made while preparing this repo
├── CONTRIBUTING.md
├── .gitignore
└── .gitattributes
```

## 4. Technologies and tools
- **HDL:** Verilog.
- **Synthesis:** Cadence Genus Synthesis Solution 20.11-s111_1, technology library `fast_vdd1v0_basicCells.lib` (45 nm), per the report.
- **Physical design:** Cadence Innovus Implementation System 20.14, per the report screenshots.
- **Simulator / waveform viewer:** not stated in the project files. Any Verilog simulator should work; commands for Icarus Verilog are given below as an example.

## 5. Instruction set

| Format | Used by | Layout (MSB → LSB) |
|---|---|---|
| (a) Immediate move | `MOV Rdst,#imm` | opcode[6] · Rdst[5] · unused[13] · imm[8] |
| (b) Register move | `MOV Rdst,Rsrc` | opcode[6] · Rdst[5] · unused[16] · Rsrc[5] |
| (c) Load | `LOAD Rdst,[addr]` | opcode[6] · Rdst[5] · unused[13] · src addr[8] |
| (d) Store | `STORE [addr],Rsrc` | opcode[6] · dst addr[8] · unused[13] · Rsrc[5] |
| (e) ALU | all others | opcode[6] · Rdst2[5] · Rdst1[5] · unused[6] · Rsrc2[5] · Rsrc1[5] |

| Opcode | Mnemonic | Operation | Opcode | Mnemonic | Operation |
|---|---|---|---|---|---|
| 000000 | MOV imm | Rdst = imm | 001001 | OR | Rdst1 = Rsrc2 \| Rsrc1 |
| 000001 | MOV reg | Rdst = Rsrc | 001010 | XOR | Rdst1 = Rsrc2 ^ Rsrc1 |
| 000010 | LOAD | Rdst = mem[addr] | 001011 | NAND | Rdst1 = ~(Rsrc2 & Rsrc1) |
| 000011 | STORE | mem[addr] = Rsrc | 001100 | NOR | Rdst1 = ~(Rsrc2 \| Rsrc1) |
| 000100 | ADD | Rdst1 = Rsrc2 + Rsrc1 | 001101 | XNOR | Rdst1 = ~(Rsrc2 ^ Rsrc1) |
| 000101 | SUB | Rdst1 = Rsrc2 − Rsrc1 | 001110 | NOT | Rdst1 = ~Rsrc1 |
| 000110 | NEG | Rdst1 = −Rsrc1 | 001111 | LLSH | Rdst1 = Rsrc2 << Rsrc1 |
| 000111 | MUL | {Rdst2,Rdst1} = Rsrc2 × Rsrc1 | 010000 | LRSH | Rdst1 = Rsrc2 >> Rsrc1 |
| 001000 | DIV | Rdst1 = Rsrc2 / Rsrc1 | | | |

## 6. Module descriptions (one file per module in `rtl/`, named `<module>.v`)

| Module | Purpose |
|---|---|
| `top_module` | Connects fetch, decode, register file, ALU and write-back. Ports: `ip_32`, `write_en`, `clk`, `reset`, `output11`, `output22` (the 16-bit ALU result split in two bytes, so the logic is not removed during synthesis). |
| `fetch` | 64 × 32 instruction memory, write counter and 6-bit PC. |
| `decode` | Extracts the source register addresses (`read_ad1` = Rsrc1 = `instr[4:0]`, `read_ad2` = Rsrc2 = `instr[9:5]`) from the opcode. |
| `register2` | 32 × 8 register file, 2 read ports, 2 write ports. |
| `alu` | Instantiates every functional unit and selects the 16-bit result by opcode. |
| `write_back` | Chooses destination register(s), write data, and data-memory read/write for each opcode; contains `data_memory`. |
| `data_memory` | 256 × 8 memory, combinational read, synchronous write. |
| `recursive_cla`, `recursive_cla_subtractor` | 8-bit carry-lookahead adder/subtractor built from `mux_4_to_1` KGP combine stages (recursive doubling); `mux2_4_to_1` gives the carry-out. |
| `wallace_tree`, `csa_1`…`csa_4`, `cla_16bit` | 8×8 Wallace-tree multiplier with a final 16-bit adder. |
| `half_adder`, `full_adder` | Basic adder cells. |
| `b8_log_left_shifter`, `b8_log_right_shifter`, `mux2_to_1` | 3-stage logarithmic shifters. |
| `non_restor_divi_algor`, `stage`, `mux_2_to_1` | 8-stage non-restoring divider with remainder correction. |
| `neg`, `not_g`, `or_g`, `xor_g`, `nand_g`, `nor_g`, `xnor_g` | Negation and bitwise logic. |

## 7. Working principle
1. **Program load:** with `write_en = 1`, each clock edge stores `ip_32` into instruction memory at an internal write counter, which then increments.
2. **Execution:** when `write_en` returns to 0 the PC starts from 0 and increments every clock. Each instruction is executed in one cycle: fetch (combinational read), decode, register read, ALU, and write-back to the register file / data memory at the next clock edge. There are no branch or halt instructions; the PC runs on and saturates at 63.
3. **MUL** writes the low byte to Rdst1 and the high byte to Rdst2. Other ALU instructions write only Rdst1.

## 8. Simulation and verification

The testbench loads this program (a = 5, b = 3, computing a³ + b³) and then runs it:

| Instruction | Meaning |
|---|---|
| `MOV R1,#5` / `MOV R2,#3` | a, b |
| `MUL R3,R1,R1` → `MUL R4,R3,R1` | R4 = a³ |
| `MUL R5,R2,R2` → `MUL R6,R5,R2` | R6 = b³ |
| `ADD R7,R4,R6` | R7 = a³ + b³ |
| `STORE MEM[10],R7` | store the result |

**Example (Icarus Verilog; not tested in the environment used to prepare this repository):**
```bash
iverilog -g2012 -I rtl -o sim rtl/top_module.v tb/top_module_tb.v
vvp sim
gtkwave top_module.vcd      # waveform dumped by the testbench
```
`tb/top_module_tb.v` does not `` `include `` the RTL, so compile both files together as above. `-I rtl` lets the `` `include `` lines in `top_module.v` find the module files.

**Synthesis (Genus):** edit the two absolute paths at the top of `synth/script.tcl`, then run it from the Genus shell. It reads `top_module.v`, uses a 10 000 ps clock, runs `syn_generic`/`syn_map`/`syn_opt`, reports area and power, and writes `netlist.v` and `constraint.sdc`.

## 9. Expected outputs
- **From the original report (original RTL):** the monitor shows the register results 25, 125, 9, 27 and 152, and the final line reports 152.
- **For the corrected RTL and testbench:** by hand trace the testbench should print `FINAL RESULT REGISTER R7 = 152` and `FINAL RESULT MEMORY[10] = 152`. *This has not been run yet.* In the original report, the memory line is not shown and the store did not target `memory[10]` (see the modification report).

## 10. Results recorded in the report (original RTL)

| Item | Value (as shown in the report screenshots) |
|---|---|
| Genus cells / total area | 9197 cells / 38845.386 (library area units) |
| Power (Genus) | leakage 2022.013 nW, internal 1329270.454 nW, net 152004.273 nW, switching 1481274.727 nW |
| Innovus `optDesign` summary | WNS 0.001 ns, TNS 0.000, 0 violating paths, density 84.029 %; the log also lists 5 errors (`IMPSP-365`) and 68 warnings |
| Floorplan | aspect ratio 1, core utilisation 0.75, core-to-die spacing 0.25 µm |

## 11. Known limitations
- Divider: the divisor uses only 7 bits (`a[6:0]`), so divisors ≥ 128 give wrong results. Only the quotient is written back.
- No branch, jump or halt instructions; the PC free-runs and saturates at 63.
- The register file and instruction memory have no reset/initial values (unwritten locations read as `x` in simulation). `register2` lists `posedge reset` in its sensitivity list with an empty reset branch.
- Loading a second program while the PC holds a valid value executes instructions during the load.
- If Rdst1 and Rdst2 of a `MUL` name the same register, the high byte wins.
- The provided testbench exercises only MOV-immediate, MUL, ADD and STORE. LOAD, register MOV, SUB, NEG, DIV, logic and shift instructions are not covered by any testbench.
- Memories are flip-flop arrays in synthesis (no SRAM macros).
- Synthesis/layout results predate the RTL corrections.

## 12. Future improvements (suggestions, not implemented)
Widen the divider datapath for 8-bit divisors; add a self-checking testbench covering every opcode; add reset/initialisation for the register file; add program-counter control (branch/halt); re-run synthesis and Innovus on the corrected RTL and resolve the `IMPSP-365` errors.

## 13. Author and acknowledgements
Y. Hemanth Kumar (Roll No. 124EC0022), Department of Electronics and Communication Engineering, IIITDM Kurnool, academic year 2025–26 (from the project report). Acknowledgements: *to be added by the author.*

## License
*Not yet chosen.* See the notes accompanying this repository.

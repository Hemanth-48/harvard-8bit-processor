# Modification Report

## Files reviewed
`top_module.v`, `top_module_tb.v`, `script.tcl`, `Harvard_8_bit_processor_design.pdf` (specification), `124ec0022_harvard_processor.pdf` (report). Each correction below is marked with a `// FIX:` comment on the modified line in the source.

## Files modified
`rtl/` module files (functional fixes in `alu.v`, `write_back.v`, `fetch.v`, `top_module.v`), `tb/top_module_tb.v` (testbench fixes), `synth/script.tcl` (comment-only note; no command changed). All other content is unchanged apart from Windows (CRLF) line endings converted to LF.

## Structure change
The original single `top_module.v` was split into one file per module in `rtl/` (31 module files + `top_module.v`, which `include`s them). The code was moved verbatim; expanding the includes reproduces the original text exactly (checked by script, ignoring whitespace). `// FIX:` comments moved with their modules.

## Corrections

| File | Original issue | Modification | Reason |
|---|---|---|---|
| rtl/write_back.v (STORE) | `write_address = instruction[7:0]` | `instruction[25:18]` | Format (d) puts the destination address in bits [25:18]. The old code wrote to address 7 (the Rsrc field zero-extended), not `MEM[10]`. |
| rtl/top_module.v (`wb1`) | `.reg_data_in(B)` | `.reg_data_in(A)` | STORE and register-MOV carry Rsrc in `instr[4:0]`, which `decode` routes to `A`; `B` reads R0, so STORE/MOV used R0 as the data. |
| rtl/alu.v | `sub1(a,b,…)` | `sub1(b,a,…)` | Spec: SUB = Rsrc2 − Rsrc1; `a` = Rsrc1, `b` = Rsrc2, so the old order computed Rsrc1 − Rsrc2. |
| rtl/alu.v | `b_8_l(a,b[2:0],…)`, `b_8_r(a,b[2:0],…)` | `(b,a[2:0],…)` | Spec: LLSH/LRSH = Rsrc2 shifted by Rsrc1; the old code shifted Rsrc1 by Rsrc2. |
| rtl/alu.v | Shift amount used only `[2:0]` | Result forced to 0 when `a[7:3] != 0` | An 8-bit logical shift by ≥ 8 must give 0; old code wrapped (shift by 8 acted as shift by 0). |
| rtl/write_back.v | ADD, SUB, DIV in the dual-write (MUL) case | Moved to the single-write case | They wrote an always-zero upper byte into the register named by `instr[25:21]` (R0 in the testbench), clobbering it. |
| rtl/fetch.v | `if(counter<60)` | `if(counter<63)` | Spec has 64 instruction locations; old limit made slots 61–63 unloadable. |
| rtl/top_module.v | `alu` `clk`/`reset` and `write_back` `reset` unconnected | Connected to top-level `clk`/`reset` | Floating inputs (`write_back.reset` feeds `data_memory.reset`); lint/synthesis warnings. Behaviour of `alu` unchanged (ports unused). |
| tb/top_module_tb.v | Each instruction held `#20` with `write_en=1` | `#10` | Two clock edges per instruction stored every instruction twice in consecutive slots (visible in the report: `x` instruction at t = 335). |
| tb/top_module_tb.v | Final line labelled `R6` but prints `registers[7]` | Label changed to `R7` | Wrong label. |
| tb/top_module_tb.v | `$stop` at end | `$finish` | `$stop` pauses and waits for input in command-line simulators. |
| tb/top_module_tb.v | Comment `MOV R1, #2` | `#5` | Encoded immediate is 5. |

## Existing issues left unresolved (need your permission or a design decision)
1. **Divider divisor limited to 7 bits** (`a[6:0]`): a correct fix needs a wider remainder register in `stage`, i.e. a redesign of your divider.
2. `register2`: `posedge reset` in the sensitivity list with an empty reset branch; registers have no reset values.
3. Instruction/data memory and the register file are never initialised (`x` in simulation).
4. No halt/branch; PC free-runs; reloading while the PC is valid executes during load.
5. Report section 7.7 (`writeback`, different ports) and the report's `top_module` listing do not match the simulated `top_module.v` (this repo's RTL).
6. Report screenshots (timing 20 ns per instruction, no memory line) correspond to the original RTL/testbench and will not match the corrected files.
7. Innovus log shows 5 errors (`IMPSP-365`) and 68 warnings; not investigated.

## Tests performed
- **Compilation / simulation: not performed.** No Verilog simulator is installed in the review environment and there is no network access, so I could not compile or simulate the original or corrected code.
- **Synthesis: not performed** (Cadence tools not available).
- Static checks I did run (Python scripts): `module`/`endmodule` (32/32), `begin`/`end`, `case`/`endcase` and parenthesis counts balance; every named-port instance uses a valid port of its module and no declared port is left unconnected. Positional instances (adders, muxes, shifters) were checked by hand.
- Manual trace of the testbench program through the corrected RTL gives R7 = 152 and `MEM[10] = 152`; the same trace of the original RTL gives `MEM[7] = 0` and `MEM[10] = x`.
- Opcode encodings, instruction formats, KGP adder, Wallace tree weights, shifters and divider core were checked by reading and found consistent with the spec.

## Assumptions
- The specification PDF is the reference for operand order and field positions.
- The author named in the report is the repository owner.
- Original coding style, names and the single-file RTL layout were deliberately kept; the `✅`/`🔥` emoji comments in the RTL were left as they were.
- No license was added; please choose one (MIT, Apache-2.0, GPL-3.0, or none/“all rights reserved”) and I will add it.

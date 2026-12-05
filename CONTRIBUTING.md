# Contributing

Thanks for your interest in this project. It is a course project (8-bit Harvard processor in Verilog), so contributions are welcome mainly as bug reports, review comments and small fixes.

## Reporting issues
Open an issue with: what you ran (simulator and version), the exact command, the expected vs. actual result, and the instruction sequence or testbench excerpt that reproduces it.

## Pull requests
1. Fork the repository and create a branch (`fix/<short-description>`).
2. Keep changes small and focused. Do not restructure modules or rename signals without opening an issue first.
3. Comment every functional change at the modified line, saying what was wrong and why (the existing `// FIX:` comments are the model).
4. Run the testbench (`tb/top_module_tb.v`, see the README) and include the output in the PR description.
5. Do not commit generated files (waveforms, simulator or Cadence logs) or any credentials.

## Style
Match the existing coding style of the file you edit. Each module lives in its own file in `rtl/`; `rtl/top_module.v` `include`s them all and is the only file the synthesis script reads. If you add a module, add its `include` line there.

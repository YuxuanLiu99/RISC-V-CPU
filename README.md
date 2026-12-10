# RISC-V CPU

Single-cycle and pipelined RISC-V CPU implementations from a computer architecture course. The designs are written in Verilog and include testbenches and RISC-V assembly test programs.

| CPU design | Test code |
| --- | --- |
| [Single Cycle CPU](Single%20Cycle%20CPU) | Verilog testbench, assembly test program, and instruction-memory initialization file |
| [Pipelined CPU](Pipelined%20CPU) | Verilog testbench, instruction-memory initialization file, and assembly tests for forwarding, stalls, and pipeline flushes |

In both designs, `Verilog_with_testbench/ProjectSource` contains the CPU modules and instruction-memory input. `Verilog_with_testbench/TestbenchSource` contains the testbench and supporting modules.

## License

The original code in this repository is available under the [MIT License](LICENSE).

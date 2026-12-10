`timescale 1ns / 1ns

module testbench;

   wire [31:0] Addr;
   wire        clock;
   wire        MemWrite;
   wire        RAM_CS;
   wire        RAM_WE;
   wire [31:0] ReadData;
   wire        reset;
   wire        ROM_CS;
   wire [31:0] WriteData;

   localparam SIMULATION_END = 46000;

   reset_clock	b2v_reset_clock_0(
	.reset(reset),
	.clock(clock));

   pipelined_cpu	b2v_RISCV(
	.reset(reset),
	.clock(clock),
	.ReadData(ReadData),
	.MemWriteM(MemWrite),
	.Address(Addr),
	.WriteData(WriteData));

   address_decoder	b2v_address_decoder_0(
	.MemWrite(MemWrite),
	.Addr(Addr),
	.RAM_CS(RAM_CS),
	.RAM_WE(RAM_WE),
	.ROM_CS(ROM_CS));

endmodule

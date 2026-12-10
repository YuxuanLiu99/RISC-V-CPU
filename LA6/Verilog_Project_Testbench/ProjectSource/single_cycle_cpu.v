module single_cycle_cpu
  (
    input reset, 
    input clock, 
    output [31:0] ReadData,
    output MemWrite,
    output [31:0] Addr,
    output [31:0] WriteData
  );

    wire [31:0] Instr;
    wire [31:0] PC;
    wire RegWrite;
    wire [2:0] ImmSrc;
    wire ALUSrcA;
    wire ALUSrcB;
    wire PCSrc;
    wire [3:0] ALUControl;
    wire PCTargetSrc;
    wire [1:0] StoreType;
    wire [2:0] LoadType;
    wire [1:0] ResultSrc;
    wire [6:0] op;
    wire [2:0] funct3;
    wire funct7b5;
    wire [3:0] flags;


    single_cycle_datapath datapath
      (
       .clock(clock),
       .reset(reset),
       .RegWrite(RegWrite),
       .ImmSrc(ImmSrc),
       .ALUSrcA(ALUSrcA),
       .ALUSrcB(ALUSrcB),
       .PCSrc(PCSrc),
       .ALUControl(ALUControl),
       .PCTargetSrc(PCTargetSrc),
       .StoreType(StoreType),
       .MemWrite(MemWrite),
       .LoadType(LoadType),
       .ResultSrc(ResultSrc),
       .op(op),
       .funct3(funct3),
       .funct7b5(funct7b5),
       .flags(flags),
       .ReadData_datapath(ReadData),
       .Addr_datapath(Addr),
       .WriteData_datapath(WriteData),
       .Instr_datapath(Instr),
       .PC_datapath(PC)
      );

    single_cycle_controller controller
      (
       .op(op),
       .funct3(funct3),
       .funct7b5(funct7b5),
       .flags(flags),
       .ImmSrc(ImmSrc),
       .PCTargetSrc(PCTargetSrc),
       .ALUSrcA(ALUSrcA),
       .ALUSrcB(ALUSrcB),
       .PCSrc(PCSrc),
       .ResultSrc(ResultSrc),
       .ALUControl(ALUControl),
       .RegWrite(RegWrite),
       .MemWrite(MemWrite),
       .LoadType(LoadType),
       .StoreType(StoreType)
      );

endmodule
module single_cycle_datapath
  (input clock,
   input reset,
   input RegWrite,
   input [2:0] ImmSrc,
   input ALUSrcA,
   input ALUSrcB,
   input PCSrc,
   input [3:0] ALUControl,
   input PCTargetSrc,
   input [1:0] StoreType,
   input MemWrite,
   input [2:0] LoadType,
   input [1:0] ResultSrc,
   output [6:0] op,
   output [2:0] funct3,
   output funct7b5,
   output [3:0] flags,
   output [31:0] ReadData_datapath,
   output [31:0] Addr_datapath,
   output [31:0] WriteData_datapath,
   output [31:0] Instr_datapath,
   output [31:0] PC_datapath
  );
  
  wire [31:0] PC;
  wire [31:0] PCnext;
  wire [31:0] PCtarget;
  wire [31:0] PC_mux_src0;
  wire [31:0] PC_register_D;
  wire [31:0] Instr;
  wire [31:0] rd1;
  wire [31:0] rd2;
  wire [31:0] SrcA;
  wire [31:0] SrcB;
  wire [31:0] ALUResult;
  wire [31:0] ImmExt;
  wire [31:0] ReadDataOut;
  wire [31:0] WriteData;
  wire [31:0] Result;
  wire [31:0] ReadData;

  mux2  PC_Src_mux
    (
     .d0(PCnext),
     .d1(PCtarget),
     .sel(PCSrc),
     .y(PC_register_D));
  defparam PC_Src_mux.WIDTH = 32;

  register_n  PC_register
    (
     .reset(reset),
     .clock(clock),
     .enable(1'b1),
     .D(PC_register_D),
     .Q(PC));
  
  ROM_memory  Instruction_Memory
    (
     .CS(1'b1),
     .Addr(PC[12:0]),
     .RD(Instr));
  
  register_file  RegisterFile
    (
     .reset(reset),
     .clock(clock),
     .we3(RegWrite),
     .a1(Instr[19:15]),
     .a2(Instr[24:20]),
     .a3(Instr[11:7]),
     .wd3(Result),
     .rd1(rd1),
     .rd2(rd2));

  extend_immediate_component  extend
    (
     .Instr(Instr),
     .ImmSrc(ImmSrc),
     .ImmExt(ImmExt));
  
  mux2  SrcA_mux
    (
     .d0(rd1),
     .d1(32'd0),
     .sel(ALUSrcA),
     .y(SrcA));
  defparam SrcA_mux.WIDTH = 32;

  mux2  SrcB_mux
    (
     .d0(rd2),
     .d1(ImmExt),
     .sel(ALUSrcB),
     .y(SrcB));
  defparam SrcB_mux.WIDTH = 32;

  alu  ALU
    (
     .A(SrcA),
     .B(SrcB),
     .ALUcontrol(ALUControl),
     .result(ALUResult),
     .flags(flags));

  mux2  PCtarget_mux
    (
     .d0(PC_mux_src0),
     .d1(ALUResult),
     .sel(PCTargetSrc),
     .y(PCtarget));
  defparam PCtarget_mux.WIDTH = 32;

  write_data_component  Store_Data
    (
     .StoreType(StoreType),
     .Addr(ALUResult),
     .rd2(rd2),
     .ReadData(ReadData),
     .WriteData(WriteData));

  RAM_memory  Data_Memory
    (
     .clock(clock),
     .CS(1'b1),
     .WE(MemWrite),
     .Addr(ALUResult[11:0]),
     .WD(WriteData),
     .RD(ReadData)
    );

  read_data_component Load_Data
    (
     .LoadType(LoadType),
     .Addr(ALUResult),
     .ReadData(ReadData),
     .ReadDataOut(ReadDataOut));

  mux4  Result_mux
    (
     .d0(ALUResult),
     .d1(ReadDataOut),
     .d2(PCnext),
     .d3(PCtarget),
     .sel(ResultSrc),
     .y(Result));
  defparam Result_mux.WIDTH = 32;
  
  assign funct7b5 = Instr[30];    
  assign funct3[2:0] = Instr[14:12];
  assign op[6:0] = Instr[6:0];
  assign PCnext = PC + 4;
  assign PC_mux_src0 = PC + ImmExt;
  assign Addr_datapath = ALUResult;
  assign WriteData_datapath = WriteData;
  assign ReadData_datapath = ReadData;
  assign Instr_datapath = Instr;
  assign PC_datapath = PC;
  
endmodule

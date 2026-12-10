module pipelined_datapath
    (
        input clock,
        input reset,
        input [4:0] rs1D,
        input [4:0] rs2D,
        input [4:0] rdW,
        input RegWriteW,
        input [2:0] ImmSrcD,
        input ALUSrcAE,
        input ALUSrcBE,
        input [3:0] ALUcontrolE,
        input [1:0] ResultSrcE,
        input PCTargetSrcE,
        input BranchE,
        input [2:0] funct3E,
        input JumpE,
        input MemWriteM,
        input [2:0] LoadTypeM,
        input [1:0] StoreTypeM,
        input [1:0] ResultSrcW,
        input [4:0] rs1E,
        input [4:0] rs2E,
        input [4:0] rdM,
        input RegWriteM,
        input [4:0] rdE,
        input readsRs1D,
        input readsRs2D,
        input isLoadE,
        output StallF,
        output FlushD,
        output FlushE,
        output [31:0] InstrD,
        output [31:0] InstrE,
        output [31:0] InstrM,
        output [31:0] InstrW,
        output [31:0] Instrf,
        output StallD,
        output [31:0] WriteData, // tbd output/wire
        output [31:0] Address, // tbd output/wire
        output [31:0] PCF, 
        output [31:0] PCD,
        output [31:0] PCE,
        output [31:0] ReadData
    );

    
    wire [31:0] Instr;
    wire [31:0] PCnextF;
    wire [31:0] PCtargetE;
    wire [31:0] PC_register_Din;
    wire PCSrcE;
    wire [31:0] PCnextD;
    wire [31:0] Result;
    wire [31:0] rd1D;
    wire [31:0] rd2D;
    wire [31:0] ImmExtD;
    wire [31:0] rd1E;
    wire [31:0] rd2E;
    wire [31:0] ImmExtE;
    wire [31:0] PCnextE;
    wire [31:0] ResultM;
    wire [31:0] SrcA_mux_0in;
    wire [1:0] ForwardAE;
    wire [31:0] SrcA;
    wire [31:0] SrcB_mux_0in;
    wire [1:0] ForwardBE;
    wire [31:0] SrcB;
    wire [31:0] WriteDataE;
    wire [31:0] ALU_Result;
    wire [31:0] ResultE;
    wire BranchTaken;
    wire [3:0] flags;
    wire [31:0] WriteDataM;
    wire [31:0] PCtargetM;
    wire [31:0] PCnextM;
    wire [31:0] ReadDataOutM;
    wire [31:0] ReadDataOutW;
    wire [31:0] ResultW;
    wire [31:0] PCtargetW;
    wire [31:0] PCnextW;

    ROM_memory  Instruction_Memory
        (
            .CS(1'b1), // always enabled
            .Addr(PCF[12:0]),
            .RD(Instr)
        );
    
    assign Instrf = Instr;

    mux2  PC_register_mux
        (
            .d0(PCnextF),
            .d1(PCtargetE), 
            .sel(PCSrcE), 
            .y(PC_register_Din) 
        );
    defparam PC_register_mux.WIDTH = 32;

    assign PCnextF = PCF + 4;

    register_n  PC_register
        (
            .reset(reset),
            .clock(clock),
            .enable(~StallF),
            .D(PC_register_Din),
            .Q(PCF)
        );

    fetch_decode_pipeline_register  F_D_Pipeline_Register
        (
            .InstrF(Instr),
            .InstrD(InstrD),
            .PCF(PCF),
            .PCD(PCD),
            .PCnextF(PCnextF),
            .PCnextD(PCnextD),
            .reset(reset),
            .clock(clock),
            .nStallD(~StallD),
            .FlushD(FlushD)
        );
    
    register_file  RegisterFile
        (
            .reset(reset),
            .clock(~clock),
            .we3(RegWriteW),
            .a1(rs1D),
            .a2(rs2D),
            .a3(rdW),
            .wd3(Result),
            .rd1(rd1D),
            .rd2(rd2D)
        );
    
    extend_immediate_component  extend
        (
            .Instr(InstrD),
            .ImmSrc(ImmSrcD),
            .ImmExt(ImmExtD)
        );

    decode_execute_pipeline_register  D_E_Pipeline_Register
        (
            .rd1D(rd1D),
            .rd1E(rd1E),
            .rd2D(rd2D),
            .rd2E(rd2E),
            .PCD(PCD),
            .PCE(PCE),
            .ImmExtD(ImmExtD),
            .ImmExtE(ImmExtE),
            .PCnextD(PCnextD),
            .PCnextE(PCnextE),
            .InstrD(InstrD),
            .InstrE(InstrE),
            .reset(reset),
            .clock(clock),
            .FlushE(FlushE)
        );
    
    alu  ALU
        (
            .A(SrcA),
            .B(SrcB),
            .ALUcontrol(ALUcontrolE),
            .result(ALU_Result),
            .flags(flags)
        );
    
    mux2  SrcA_mux
        (
            .d0(SrcA_mux_0in),
            .d1(32'd0),
            .sel(ALUSrcAE),
            .y(SrcA)
        );
    defparam SrcA_mux.WIDTH = 32;

    mux3  SrcA_mux_0in_mux
        (
            .d0(rd1E),
            .d1(Result),
            .d2(ResultM),
            // .d3(ResultM),
            .sel(ForwardAE),
            .y(SrcA_mux_0in)
        );
    defparam SrcA_mux_0in_mux.WIDTH = 32;

    mux2 SrcB_mux
        (
            .d0(SrcB_mux_0in),
            .d1(ImmExtE),
            .sel(ALUSrcBE),
            .y(SrcB)
        );
    defparam SrcB_mux.WIDTH = 32;

    mux3 SrcB_mux_0in_mux
        (
            .d0(rd2E),
            .d1(Result),
            .d2(ResultM),
            // .d3(ResultM),
            .sel(ForwardBE),
            .y(SrcB_mux_0in)
        );
    defparam SrcB_mux_0in_mux.WIDTH = 32;

    assign WriteDataE = SrcB_mux_0in;

    mux4  alu_result_mux
        (
            .d0(ALU_Result),
            .d1(ALU_Result),
            .d2(PCnextE),
            .d3(PCtargetE),
            .sel(ResultSrcE),
            .y(ResultE)
        );
    defparam alu_result_mux.WIDTH = 32;

    mux2  PCtarget_mux
        (
            .d0(PCE + ImmExtE),
            .d1(ResultE),
            .sel(PCTargetSrcE),
            .y(PCtargetE)
        );
    defparam PCtarget_mux.WIDTH = 32;

    branch_unit Branch_unit
        (
            .Branch(BranchE),
            .flags(flags),
            .funct3(funct3E),
            .taken(BranchTaken)
        );
    
    assign PCSrcE = BranchTaken | JumpE;

    execute_memory_pipeline_register  E_M_Pipeline_Register
        (
            .WriteDataE(WriteDataE),
            .WriteDataM(WriteDataM),
            .ResultE(ResultE),
            .ResultM(ResultM),
            .PCtargetE(PCtargetE),
            .PCtargetM(PCtargetM),
            .PCnextE(PCnextE),
            .PCnextM(PCnextM),
            .InstrE(InstrE),
            .InstrM(InstrM),
            .reset(reset),
            .clock(clock)
        );

    RAM_memory  Data_Memory
        (
            .Addr(ResultM[11:0]),
            .WD(WriteDataM),
            .WE(MemWriteM & 1'b1),
            .clock(~clock),
            .CS(1'b1),
            .RD(ReadData)
        );
    
    // assign Address = ResultM[11:0];
    assign Address = ResultM;
    
    read_data_component Load_Data
        (
            .LoadType(LoadTypeM),
            .Addr(ResultM),
            .ReadData(ReadData),
            .ReadDataOut(ReadDataOutM)
        );
    
    write_data_component  Store_Data
        (
            .StoreType(StoreTypeM),
            .Addr(ResultM),
            .rd2(WriteDataM),
            .ReadData(ReadData),
            .WriteData(WriteData)
        );

    memory_write_pipeline_register  M_WB_Pipeline_Register
        (
            .ReadDataOutM(ReadDataOutM),
            .ReadDataOutW(ReadDataOutW),
            .ResultM(ResultM),
            .ResultW(ResultW),
            .PCtargetM(PCtargetM),
            .PCtargetW(PCtargetW),
            .PCnextM(PCnextM),
            .PCnextW(PCnextW),
            .InstrM(InstrM),
            .InstrW(InstrW),
            .reset(reset),
            .clock(clock)
        );

    mux4 Result_mux
        (
            .d0(ResultW),
            .d1(ReadDataOutW),
            .d2(PCnextW),
            .d3(PCtargetW),
            .sel(ResultSrcW),
            .y(Result)
        );
    defparam Result_mux.WIDTH = 32;

    register_forward  RegisterForward
        (
            .rs1E(rs1E),
            .rs2E(rs2E),
            .rdM(rdM),
            .rdW(rdW),
            .RegWriteM(RegWriteM),
            .RegWriteW(RegWriteW),
            .ForwardAE(ForwardAE),
            .ForwardBE(ForwardBE)
        );
    
    hazards  Hazards
        (
            .rs1D(rs1D),
            .rs2D(rs2D),
            .rdE(rdE),
            .PCSrcE(PCSrcE),
            .readsRs1(readsRs1D),
            .readsRs2(readsRs2D),
            .isLoad(isLoadE),
            .StallF(StallF),
            .StallD(StallD),
            .FlushD(FlushD),
            .FlushE(FlushE)
        );

endmodule
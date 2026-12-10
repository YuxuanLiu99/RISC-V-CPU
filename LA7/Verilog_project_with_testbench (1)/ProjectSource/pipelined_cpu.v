module pipelined_cpu
    (
        input reset,
        input clock,
        output [31:0] ReadData,
        output MemWriteM,
        output [31:0] WriteData,
        output [31:0] Address
    );

    wire [31:0] PCE;
    wire [31:0] PCD;
    wire [31:0] PCF;
    wire [31:0] InstrD;
    wire [31:0] InstrE;
    wire [31:0] InstrM;
    wire [31:0] InstrW;
    wire [31:0] InstrF;
    wire StallF;
    wire StallD;
    wire FlushD;
    wire FlushE;
    wire [4:0] rs1D;
    wire [4:0] rs2D;
    wire [4:0] rdW;
    wire RegWriteW;
    wire [2:0] ImmSrcD;
    wire ALUSrcAE;
    wire ALUSrcBE;
    wire [3:0] ALUcontrolE;
    wire [1:0] ResultSrcE;
    wire PCTargetSrcE;
    wire BranchE;
    wire [2:0] funct3E;
    wire JumpE;
    wire [2:0] LoadTypeM;
    wire [1:0] StoreTypeM;
    wire [1:0] ResultSrcW;
    wire [4:0] rs1E;
    wire [4:0] rs2E;
    wire [4:0] rdM;
    wire RegWriteM;
    wire [4:0] rdE;
    wire readsRs1D;
    wire readsRs2D;
    wire isLoadE;

    pipelined_datapath Pipelined_Datapath
    (
        .clock(clock),
        .reset(reset),
        .rs1D(rs1D),
        .rs2D(rs2D),
        .rdW(rdW),
        .RegWriteW(RegWriteW),
        .ImmSrcD(ImmSrcD),
        .ALUSrcAE(ALUSrcAE),
        .ALUSrcBE(ALUSrcBE),
        .ALUcontrolE(ALUcontrolE),
        .ResultSrcE(ResultSrcE),
        .PCTargetSrcE(PCTargetSrcE),
        .BranchE(BranchE),
        .funct3E(funct3E),
        .JumpE(JumpE),
        .MemWriteM(MemWriteM),
        .LoadTypeM(LoadTypeM),
        .StoreTypeM(StoreTypeM),
        .ResultSrcW(ResultSrcW),
        .rs1E(rs1E),
        .rs2E(rs2E),
        .rdM(rdM),
        .RegWriteM(RegWriteM),
        .rdE(rdE),
        .readsRs1D(readsRs1D),
        .readsRs2D(readsRs2D),
        .isLoadE(isLoadE),
        .StallF(StallF),
        .FlushD(FlushD),
        .FlushE(FlushE),
        .InstrD(InstrD),
        .InstrE(InstrE),
        .InstrM(InstrM),
        .InstrW(InstrW),
        .Instrf(InstrF),
        .StallD(StallD), // tbd output/wire
        .WriteData(WriteData), // tbd output/wire
        .Address(Address), // tbd output/wire
        .PCF(PCF), 
        .PCD(PCD), 
        .PCE(PCE),
        .ReadData(ReadData)
    );

    pipelined_controller Pipelined_Controller
    (
        .InstrD(InstrD),
        .InstrE(InstrE),
        .InstrM(InstrM),
        .InstrW(InstrW),
        .ImmSrcD(ImmSrcD),
        .readsRs1D(readsRs1D),
        .readsRs2D(readsRs2D),
        .rs1D(rs1D),
        .rs2D(rs2D),
        .rdE(rdE),
        .funct3E(funct3E),
        .rs1E(rs1E),
        .rs2E(rs2E),
        .JumpE(JumpE),
        .BranchE(BranchE),
        .PCTargetSrcE(PCTargetSrcE),
        .ALUSrcAE(ALUSrcAE),
        .ALUSrcBE(ALUSrcBE),
        .ALUcontrolE(ALUcontrolE),
        .isLoadE(isLoadE),
        .ResultSrcE(ResultSrcE),
        .RegWriteM(RegWriteM),
        .MemWriteM(MemWriteM),
        .LoadTypeM(LoadTypeM),
        .StoreTypeM(StoreTypeM),
        .rdM(rdM),
        .ResultSrcW(ResultSrcW),
        .RegWriteW(RegWriteW),
        .rdW(rdW)
    );

endmodule
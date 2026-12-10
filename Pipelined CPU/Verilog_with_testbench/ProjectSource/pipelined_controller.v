module pipelined_controller
    (
        input [31:0] InstrD,
        input [31:0] InstrE,
        input [31:0] InstrM,
        input [31:0] InstrW,
        output [2:0] ImmSrcD,
        output readsRs1D,
        output readsRs2D,
        output [4:0] rs1D,
        output [4:0] rs2D,
        output [4:0] rdE,
        output [2:0] funct3E,
        output [4:0] rs1E,
        output [4:0] rs2E,
        output JumpE,
        output BranchE,
        output PCTargetSrcE,
        output ALUSrcAE,
        output ALUSrcBE,
        output [3:0] ALUcontrolE,
        output isLoadE,
        output [1:0] ResultSrcE,
        output RegWriteM,
        output MemWriteM,
        output [2:0] LoadTypeM,
        output [1:0] StoreTypeM,
        output [4:0] rdM,
        output [1:0] ResultSrcW,
        output RegWriteW,
        output [4:0] rdW
    );

    wire [6:0] opD;
    wire [2:0] funct3D;
    wire funct7b5D;

    assign opD = InstrD[6:0];
    assign funct3D = InstrD[14:12];
    assign rs1D = InstrD[19:15];
    assign rs2D = InstrD[24:20];
    assign funct7b5D = InstrD[30];

    wire [6:0] opE;
    wire funct7b5E;

    assign opE = InstrE[6:0];
    assign rdE = InstrE[11:7];
    assign funct3E = InstrE[14:12];
    assign rs1E = InstrE[19:15];
    assign rs2E = InstrE[24:20];
    assign funct7b5E = InstrE[30];

    wire [6:0] opM;
    wire [2:0] funct3M;
    wire funct7b5M;

    assign opM = InstrM[6:0];
    assign rdM = InstrM[11:7];
    assign funct3M = InstrM[14:12];
    assign funct7b5M = InstrM[30];

    wire [6:0] opW;
    wire [2:0] funct3W;
    wire funct7b5W;

    assign opW = InstrW[6:0];
    assign rdW = InstrW[11:7];
    assign funct3W = InstrW[14:12];
    assign funct7b5W = InstrW[30];

    // wire JumpD;
    // wire BranchD;
    // wire PCTargetSrcD;
    // wire ALUSrcAD;
    // wire ALUSrcBD;
    // wire [3:0] ALUControlD;
    // wire [1:0] ResultSrcD;
    // wire RegWriteD;
    // wire MemWriteD;
    // wire [2:0] LoadTypeD;
    // wire [1:0] StoreTypeD;
    // wire isLoadD;

    control_unit Decode_Controller
        (
            .op(opD),
            .funct3(funct3D),
            .funct7b5(funct7b5D),
            .ImmSrc(ImmSrcD),
            .Jump(), //tbd
            .Branch(), //tbd
            .PCTargetSrc(), //tbd
            .ALUSrcA(), //tbd
            .ALUSrcB(), //tbd
            .ALUControl(), //tbd
            .ResultSrc(), //tbd
            .RegWrite(), //tbd
            .MemWrite(), //tbd
            .LoadType(), //tbd
            .StoreType(), //tbd
            .readsRs1(readsRs1D),
            .readsRs2(readsRs2D),
            .isLoad() //tbd
        );  

    // wire [2:0] ImmSrcE;
    // wire RegWriteE;
    // wire MemWriteE;
    // wire [2:0] LoadTypeE;
    // wire [1:0] StoreTypeE;
    // wire readsRs1E;
    // wire readsRs2E;

    control_unit Execute_Controller
        (
            .op(opE),
            .funct3(funct3E),
            .funct7b5(funct7b5E),
            .ImmSrc(), //tbd
            .Jump(JumpE),
            .Branch(BranchE),
            .PCTargetSrc(PCTargetSrcE),
            .ALUSrcA(ALUSrcAE),
            .ALUSrcB(ALUSrcBE),
            .ALUControl(ALUcontrolE),
            .ResultSrc(ResultSrcE),
            .RegWrite(), //tbd
            .MemWrite(), //tbd
            .LoadType(), //tbd
            .StoreType(), //tbd
            .readsRs1(), //tbd
            .readsRs2(), //tbd
            .isLoad(isLoadE)
        );
    
    // wire [2:0] ImmSrcM;
    // wire JumpM;
    // wire BranchM;
    // wire PCTargetSrcM;
    // wire ALUSrcAM;
    // wire ALUSrcBM;
    // wire [3:0] ALUControlM;
    // wire [1:0] ResultSrcM;
    // wire readsRs1M;
    // wire readsRs2M;
    // wire isLoadM;

    control_unit Memory_Controller
        (
            .op(opM),
            .funct3(funct3M),
            .funct7b5(funct7b5M),
            .ImmSrc(), //tbd
            .Jump(), //tbd
            .Branch(), //tbd
            .PCTargetSrc(), //tbd
            .ALUSrcA(), //tbd
            .ALUSrcB(), //tbd
            .ALUControl(), //tbd
            .ResultSrc(), //tbd
            .RegWrite(RegWriteM),
            .MemWrite(MemWriteM),
            .LoadType(LoadTypeM),
            .StoreType(StoreTypeM),
            .readsRs1(), //tbd
            .readsRs2(), //tbd
            .isLoad() //tbd
        );

    // wire [2:0] ImmSrcW;
    // wire JumpW;
    // wire BranchW;
    // wire PCTargetSrcW;
    // wire ALUSrcAW;
    // wire ALUSrcBW;
    // wire [3:0] ALUControlW;
    // wire MemWriteW;
    // wire [2:0] LoadTypeW;
    // wire [1:0] StoreTypeW;
    // wire readsRs1W;
    // wire readsRs2W;
    // wire isLoadW;

    control_unit Writeback_Controller
        (
            .op(opW),
            .funct3(funct3W),
            .funct7b5(funct7b5W),
            .ImmSrc(), //tbd
            .Jump(), //tbd
            .Branch(), //tbd
            .PCTargetSrc(), //tbd
            .ALUSrcA(), //tbd
            .ALUSrcB(), //tbd
            .ALUControl(), //tbd
            .ResultSrc(ResultSrcW),
            .RegWrite(RegWriteW),
            .MemWrite(), //tbd
            .LoadType(), //tbd
            .StoreType(), //tbd
            .readsRs1(), //tbd
            .readsRs2(), //tbd
            .isLoad() //tbd
        );

endmodule
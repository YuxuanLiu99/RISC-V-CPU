module single_cycle_controller
  (
    input [6:0] op, 
    input [2:0] funct3,
    input funct7b5,
    input [3:0] flags,
    output [2:0] ImmSrc,
    output PCTargetSrc,
    output ALUSrcA,
    output ALUSrcB,
    output PCSrc,
    output [1:0] ResultSrc,
    output [3:0] ALUControl,
    output RegWrite,
    output MemWrite,
    output [2:0] LoadType,
    output [1:0] StoreType
  );

  wire MemAdr;
  wire ExecuteI;
  wire AUIPC;
  wire ExecuteR;
  wire LUI;
  wire BR;
  wire JALR;
  wire JAL;
  wire [1:0] ALUOp;
  wire Jump;
  wire Branch;
  wire BranchTaken;

  instruction_decoder  instruction_decoder 
    (
     .op(op),
     .MemAdr(MemAdr),
     .ExecuteI(ExecuteI),
     .AUIPC(AUIPC),
     .ExecuteR(ExecuteR),
     .LUI(LUI),
     .BR(BR),
     .JALR(JALR),
     .JAL(JAL)
    );

  control_signals_logic  ControlSignalsLogic
    (
     .opb5(op[5]),
     .MemAdr(MemAdr),
     .ExecuteR(ExecuteR),
     .ExecuteI(ExecuteI),
     .AUIPC(AUIPC),
     .LUI(LUI),
     .JALR(JALR),
     .BR(BR),
     .JAL(JAL),
     .ALUSrcA(ALUSrcA),
     .ALUSrcB(ALUSrcB),
     .ResultSrc(ResultSrc),
     .RegWrite(RegWrite),
     .MemWrite(MemWrite),
     .ALUOp(ALUOp)
    ); 

  alu_decoder ALU_decoder
    (
     .ALUOp(ALUOp),
     .funct3(funct3),
     .funct7b5(funct7b5),
     .opb5(op[5]),
     .ALUControl(ALUControl)
    );

  load_store_decoder Load_store_decoder
    (
     .funct3(funct3),
     .LoadType(LoadType),
     .StoreType(StoreType)
    );
  
  imm_src_decoder Imm_src_decoder
    (
     .op(op),
     .ImmSrc(ImmSrc)
    );
  
  branch_unit Branch_unit
    (
     .Branch(Branch),
     .flags(flags),
     .funct3(funct3),
     .taken(BranchTaken)
    );
  
  assign Jump = JAL | JALR;
  assign Branch = BR;
  assign PCTargetSrc = JALR;
  assign PCSrc = Jump | BranchTaken;

endmodule

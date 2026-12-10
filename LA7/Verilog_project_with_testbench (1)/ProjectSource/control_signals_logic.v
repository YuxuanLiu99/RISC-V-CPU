module control_signals_logic(
    input        opb5,
    input        MemAdr,
    input        ExecuteR,
    input        ExecuteI,
    input        AUIPC,
    input        LUI,
    input        JALR,
    input        BR,
    input        JAL,
    output       ALUSrcA,
    output       ALUSrcB,
    output [1:0] ResultSrc,
    output       RegWrite,
    output       MemWrite,
    output [1:0] ALUOp,
    output       readsRs1,
    output       readsRs2,
    output       isLoad
);

    assign ALUSrcA = LUI;
    assign ALUSrcB = ExecuteI | MemAdr | JALR | LUI;
    assign ResultSrc[1] = JAL | JALR | BR | AUIPC;
    assign ResultSrc[0] = (MemAdr & ~opb5) | BR | AUIPC;
    assign RegWrite = ExecuteR | ExecuteI | LUI | AUIPC | JAL | JALR | (MemAdr & ~opb5);
    assign MemWrite = (opb5 & MemAdr);
    assign ALUOp[1] = ExecuteR | ExecuteI;
    assign ALUOp[0] = BR;
    assign readsRs1 = ~(JAL | AUIPC | LUI);
    assign readsRs2 = ExecuteR | BR | (opb5 & MemAdr);
    assign isLoad = (~opb5 & MemAdr);

endmodule

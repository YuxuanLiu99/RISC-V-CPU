module instruction_decoder
(
    input [6:0] op,
    output      MemAdr, //lw or sw instruction
    output      ExecuteI, //I-type instruction
    output      AUIPC, //AUIPC instruction
    output      ExecuteR, //R-type instruction
    output      LUI, //LUI instruction
    output      BR, //Conditional branch instruction
    output      JALR, //JALR instruction
    output      JAL //Jumps
);

    wire isLoad;
    wire isStore;
    wire isItype;
    wire isRtype;
    wire isBR;
    wire isJAL;
    wire isAUIPC;
    wire isLUI;
    wire isJALR;

    assign isLoad = (op == 7'h03);  // opcode for lw
    assign isStore = (op == 7'h23);  // opcode for sw
    assign MemAdr = (isLoad | isStore); // lw or sw instruction
    
    assign isItype = (op == 7'h13); // opcode for I-type instructions
    assign ExecuteI = isItype;

    assign isRtype = (op == 7'h33); // opcode for R-type instructions
    assign ExecuteR = isRtype;

    assign isBR = (op == 7'h63); // opcode for branch instructions
    assign BR = isBR;

    assign isJAL = (op == 7'h6F); // opcode for JAL instruction
    assign JAL = isJAL;

    assign isAUIPC = (op == 7'h17); // opcode for AUIPC instruction
    assign AUIPC = isAUIPC;

    assign isLUI = (op == 7'h37); // opcode for LUI instruction
    assign LUI = isLUI;

    assign isJALR = (op == 7'h67); // opcode for JALR instruction
    assign JALR = isJALR;

endmodule
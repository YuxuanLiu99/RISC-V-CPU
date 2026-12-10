module branch_unit
(
    input Branch,
    input [3:0] flags,
    input [2:0] funct3,
    output taken
);

    wire v, c, n, z;
    assign {v,c,n,z} = flags;

    reg cond;

    assign taken = Branch & cond;
    always @(v, c, n, z, funct3) 
        case (funct3)
            3'b000: cond <= z; // beq
            3'b001: cond <= ~z; // bne
            3'b100: cond <= n ^ v; // blt
            3'b101: cond <= ~(n ^ v); // bge
            3'b110: cond <= ~c; // bltu
            3'b111: cond <= c; // bgeu
            default: cond <= 1'b0;
        endcase

endmodule
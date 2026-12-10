module imm_src_decoder (
    input [6:0] op,
    output reg [2:0] ImmSrc
);

    always @(op) begin
        case (op)
            7'b0000011: ImmSrc = 3'b000; // Load instructions 
            7'b0010011: ImmSrc = 3'b000; // ALU immediate instructions
            7'b1100111: ImmSrc = 3'b000; // Jump and link register instructions
            7'b0100011: ImmSrc = 3'b001; // Store instructions
            7'b1100011: ImmSrc = 3'b010; // Branch instructions
            7'b1101111: ImmSrc = 3'b011; // Jump and link instructions
            7'b0010111: ImmSrc = 3'b100; // Add upper immediate to PC instructions
            7'b0110111: ImmSrc = 3'b100; // Load upper immediate instructions
            default: ImmSrc = 3'bxxx; // Invalid opcode
        endcase
    end
endmodule
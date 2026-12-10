module alu_decoder
(
	input [1:0] ALUOp,
	input [2:0] funct3,
	input funct7b5,
	input opb5,
	output reg [3:0] ALUControl
);

    // ALU decoder truth table:
    //  ALUOp | funct3 | funct7b5 | opb5 | ALUControl | Function
    // -----------------------------------------------------------
    //  00    |  xxx   |    x     |  x   |    0000     |   ADD 
    //  01    |  xxx   |    x     |  x   |    0001     |   SUB
    //  10    |  000   |    00, 01, 10   |    0000     |   ADD immediate
    //  10    |  000   |    1     |  1   |    0001     |   SUB 
    //  10    |  111   |    x     |  x   |    0010     |   AND
    //  10    |  110   |    x     |  x   |    0011     |   OR
    //  10    |  010   |    x     |  0   |    0101     |   SLT immediate
    //  10    |  011   |    x     |  0   |    1001     |   SLT immediate unsigned
    //  10    |  010   |    x     |  1   |    0101     |   SLT 
    //  10    |  011   |    x     |  1   |    1001     |   SLT unsigned
    //  10    |  001   |    x     |  1   |    0110     |   SLL
    //  10    |  001   |    0     |  0   |    0110     |   SLL immediate
    //  10    |  100   |    x     |  x   |    0100     |   XOR
    //  10    |  101   |    0     |  x   |    0111     |   SRL
    //  10    |  101   |    1     |  x   |    1000     |   SRA
    // -----------------------------------------------------------

    always @(ALUOp, funct3, funct7b5, opb5) begin
        case (ALUOp)
            2'b00: ALUControl <= 4'b0000; // ADD function  
            2'b01: ALUControl <= 4'b0001; // SUB function
            2'b10: begin
                case (funct3)
                    3'b000: ALUControl <= (funct7b5 & opb5) ? 4'b0001 : 4'b0000; // SUB/ADD immediate instructions
                    3'b111: ALUControl <= 4'b0010; // AND immediate function
                    3'b110: ALUControl <= 4'b0011; // OR immediate function
                    3'b010: ALUControl <= 4'b0101; // SLT function
                    3'b011: ALUControl <= 4'b1001; // SLT unsigned function
                    3'b001: ALUControl <= 4'b0110; // SLL immediate function
                    3'b100: ALUControl <= 4'b0100; // XOR immediate function
                    3'b101: ALUControl <= funct7b5 ? 4'b1000 : 4'b0111; // SRL/SRA immediate function
                    default: ALUControl <= 4'bxxxx; // Invalid funct3
                endcase
            end
            default: ALUControl <= 4'bxxxx; // Invalid ALUOp
        endcase
    end

endmodule

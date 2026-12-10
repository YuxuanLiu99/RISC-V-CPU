module alu
    (input [31:0] A,
     input [31:0] B,
     input [3:0] ALUcontrol,
     output reg [31:0] result, 
     output [3:0] flags
    );

    wire [31:0] condinvb;
    wire [31:0] sum;
    wire        v, c, n, z; // flags: overflow, carry, negative, zero
    wire        cout;       // carry out from adder

    // Condition 1: Is addition, subtraction, or set less than?
    // 3 = ALUcontrol[3], 2 = ALUcontrol[2], 1 = ALUcontrol[1], 0 = ALUcontrol[0], control signals decides the operation
    //       \(1,0)
    //   (3,2)\ 00 | 01 | 11 | 10
    //         -------------------
    //    00  |  1 |  1 |  0 |  0
    //    01  |  0 |  1 |  0 |  0
    //    11  |  - |  - |  - |  -
    //    10  |  - |  - |  - |  -
    wire        Condition1;
    assign Condition1 = (~ALUcontrol[3] & ~ALUcontrol[2] & ~ALUcontrol[1]) | (~ALUcontrol[3] & ~ALUcontrol[1] & ALUcontrol[0]);

    // Condition 2: A and result have different signs
    wire        Condition2;
    assign Condition2 = (A[31] ^ sum[31]);

    // Condition 3: Possible overflow
    // A and B have the same sign for addition (ALUcontrol[0] = 0),
    // Or, A and B have opposite signs for subtraction (ALUcontrol[0] = 1).
    //
    // A[31] | B[31] | ALUcontrol[0] | Condition 3 | XOR of all 3
    // -----------------------------------------------------------
    //   0   |   0   |       0       |     1       |      0
    //   0   |   0   |       1       |     0       |      1
    //   0   |   1   |       0       |     0       |      1
    //   0   |   1   |       1       |     1       |      0
    //   1   |   0   |       0       |     0       |      1
    //   1   |   0   |       1       |     1       |      0
    //   1   |   1   |       0       |     1       |      0
    //   1   |   1   |       1       |     0       |      1
    // -----------------------------------------------------------
    //
    // Condition 3 represents the complement of the sum of the 3 (XOR)
    wire        Condition3;
    assign Condition3 = ~(A[31] ^ B[31] ^ ALUcontrol[0]);

    // Logic to perform arithmatic and logic operations
    assign condinvb = B ^ {32{ALUcontrol[0]}}; // invert B if subtraction or set less than
    assign {cout, sum} = A + condinvb + {31'b0, ALUcontrol[0]}; // add A and B (or -B) with carry in
    
    // Logic to produce flags
    assign flags = {v, c, n, z};
    assign z = (result == 32'b0);
    assign n = result[31];
    assign c = cout & Condition1;
    assign v = Condition1 & Condition2 & Condition3;

    always @(ALUcontrol, sum, A, B, v, c, cout)
        case (ALUcontrol)
            4'b0000: result <= sum; //add
            4'b0001: result <= sum; //subtract
            4'b0010: result <= A & B; //and
            4'b0011: result <= A | B; //or
            4'b0100: result <= A ^ B; //xor
            4'b0101: result <= {31'b0, (sum[31] ^ v)}; //set less than
            4'b0110: result <= A << B[4:0]; //shift left logical
            4'b0111: result <= A >> B[4:0]; //shift right logical
            4'b1000: result <= $signed(A) >>> B[4:0]; //shift right arithmetic
            4'b1001: result <= {31'b0, ~cout}; //set less than unsigned
            default: result <= 32'bx;
        endcase

endmodule
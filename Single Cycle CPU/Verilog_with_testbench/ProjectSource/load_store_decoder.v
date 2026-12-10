module load_store_decoder
  (input [2:0] funct3,
   output reg [2:0] LoadType,
   output reg [1:0] StoreType
);

    always @(funct3) begin
        case(funct3)
            3'b010: begin LoadType <= 3'b000; StoreType <= 2'b00; end // word
            3'b100: begin LoadType <= 3'b001; StoreType <= 2'bxx; end // byte zero extend
            3'b000: begin LoadType <= 3'b010; StoreType <= 2'b01; end // byte sign extend
            3'b101: begin LoadType <= 3'b100; StoreType <= 2'bxx; end // half zero extend
            3'b001: begin LoadType <= 3'b101; StoreType <= 2'b10; end // half sign extend
            default: begin LoadType <= 3'bxxx; StoreType <= 2'bxx; end // undefined
        endcase
    end
        
endmodule




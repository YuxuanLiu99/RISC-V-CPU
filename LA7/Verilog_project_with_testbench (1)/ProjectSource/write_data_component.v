module write_data_component
(
    input [1:0] StoreType,
    input [31:0] Addr,
    input [31:0] rd2,
    input [31:0] ReadData,
    output reg [31:0] WriteData
);

    wire [7:0] RDByte0;
    wire [7:0] RDByte1;
    wire [7:0] RDByte2; 
    wire [7:0] RDByte3;  
    wire [7:0] rd2Byte0;   
    wire [7:0] rd2Byte1;
    wire [31:0] Byte0;
    wire [31:0] Byte1;
    wire [31:0] Byte2;
    wire [31:0] Byte3;
    wire [31:0] HalfWord0;
    wire [31:0] HalfWord1;

    assign RDByte0 = ReadData[7:0];
    assign RDByte1 = ReadData[15:8];
    assign RDByte2 = ReadData[23:16];
    assign RDByte3 = ReadData[31:24];
    assign rd2Byte0 = rd2[7:0];
    assign rd2Byte1 = rd2[15:8];
    assign Byte0 = {RDByte3, RDByte2, RDByte1, rd2Byte0};
    assign Byte1 = {RDByte3, RDByte2, rd2Byte0, RDByte0};
    assign Byte2 = {RDByte3, rd2Byte0, RDByte1, RDByte0};
    assign Byte3 = {rd2Byte0, RDByte2, RDByte1, RDByte0};
    assign HalfWord0 = {RDByte3, RDByte2, rd2Byte1, rd2Byte0};
    assign HalfWord1 = {rd2Byte1, rd2Byte0, RDByte1, RDByte0};

    always @(StoreType, Addr, rd2, Byte0, Byte1, Byte2, Byte3, HalfWord0, HalfWord1) begin
        case (StoreType[1])
            1'b0: begin
                case (StoreType[0])
                    1'b0: WriteData <= rd2; // store word
                    1'b1: begin // store byte
                        case (Addr[1:0])
                            2'b00: WriteData <= Byte0;
                            2'b01: WriteData <= Byte1;
                            2'b10: WriteData <= Byte2;
                            2'b11: WriteData <= Byte3;
                            default: WriteData <= 32'bx; // undefined
                        endcase
                    end
                    default: WriteData <= 32'bx; // undefined
                endcase
            end
            1'b1: begin // store half
                case (Addr[1])
                    1'b0: WriteData <= HalfWord0;
                    1'b1: WriteData <= HalfWord1;
                    default: WriteData <= 32'bx; // undefined
                endcase
            end
            default: WriteData <= 32'bx; // undefined    
        endcase
    end
    
endmodule

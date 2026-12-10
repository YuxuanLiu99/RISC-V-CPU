module read_data_component
(
    input [2:0] LoadType,
    input [31:0] Addr,
    input [31:0] ReadData,
    output reg [31:0] ReadDataOut
);

    always @(LoadType, ReadData, Addr) begin
        case(LoadType)
            3'b000: ReadDataOut <= ReadData; // load word
            3'b001: begin // load byte (zero extend)
                case (Addr[1:0])
                    2'b00: ReadDataOut <= {24'b0, ReadData[7:0]}; 
                    2'b01: ReadDataOut <= {24'b0, ReadData[15:8]}; 
                    2'b10: ReadDataOut <= {24'b0, ReadData[23:16]}; 
                    2'b11: ReadDataOut <= {24'b0, ReadData[31:24]}; 
                    default: ReadDataOut <= 32'bx; // undefined
                endcase
            end
            3'b010: begin // load byte (sign extend)
                case (Addr[1:0])
                    2'b00: ReadDataOut <= {{24{ReadData[7]}}, ReadData[7:0]}; 
                    2'b01: ReadDataOut <= {{24{ReadData[15]}}, ReadData[15:8]};
                    2'b10: ReadDataOut <= {{24{ReadData[23]}}, ReadData[23:16]};
                    2'b11: ReadDataOut <= {{24{ReadData[31]}}, ReadData[31:24]};
                    default: ReadDataOut <= 32'bx; // undefined
                endcase
            end 
            3'b100: begin // load half (zero extend)
                case (Addr[1])
                    1'b0: ReadDataOut <= {16'b0, ReadData[15:0]}; 
                    1'b1: ReadDataOut <= {16'b0, ReadData[31:16]};
                    default: ReadDataOut <= 32'bx; // undefined
                endcase
            end
            3'b101: begin // load half (sign extend)
                case (Addr[1])
                    1'b0: ReadDataOut <= {{16{ReadData[15]}}, ReadData[15:0]}; 
                    1'b1: ReadDataOut <= {{16{ReadData[31]}}, ReadData[31:16]};
                    default: ReadDataOut <= 32'bx; // undefined
                endcase
            end
            default: ReadDataOut <= 32'bx; // undefined
        endcase
    end

endmodule   
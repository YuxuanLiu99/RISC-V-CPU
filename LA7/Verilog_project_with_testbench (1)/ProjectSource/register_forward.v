module register_forward
    (
        input [4:0] rs1E,
        input [4:0] rs2E,
        input [4:0] rdM,
        input [4:0] rdW,
        input RegWriteM,
        input RegWriteW,
        output reg [1:0] ForwardAE,
        output reg [1:0] ForwardBE
    );

    always @(*) begin
        if (((rs1E == rdM) & RegWriteM) & (rs1E != 5'b0)) begin
            ForwardAE <= 2'b10;
        end
        else if (((rs1E == rdW) & RegWriteW) & (rs1E != 5'b0)) begin
            ForwardAE <= 2'b01;
        end
        else begin
            ForwardAE <= 2'b00;
        end
    end

    always @(*) begin
        if (((rs2E == rdM) & RegWriteM) & (rs2E != 5'b0)) begin
            ForwardBE <= 2'b10;
        end
        else if (((rs2E == rdW) & RegWriteW) & (rs2E != 5'b0)) begin
            ForwardBE <= 2'b01;
        end
        else begin
            ForwardBE <= 2'b00;
        end
    end

endmodule
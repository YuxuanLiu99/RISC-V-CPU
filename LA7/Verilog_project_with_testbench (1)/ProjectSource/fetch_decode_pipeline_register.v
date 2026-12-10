module fetch_decode_pipeline_register
    (
        input [31:0] InstrF,
        output [31:0] InstrD,
        input [31:0] PCF,
        output [31:0] PCD,
        input [31:0] PCnextF,
        output [31:0] PCnextD,
        input reset,
        input clock,
        input nStallD,
        input FlushD
    );

    wire [31:0] InstrFD_Din;

    mux2 InstrFD_Din_mux
        (
            .d0(InstrF),
            .d1(32'h13), // NOP
            .sel(FlushD),
            .y(InstrFD_Din)
        );
    defparam InstrFD_Din_mux.WIDTH = 32;

    register_n InstrFD
        (
            .reset(reset),
            .clock(clock),
            .enable(nStallD),
            .D(InstrFD_Din),
            .Q(InstrD)
        );
    
    register_n PCFD
        (
            .reset(reset),
            .clock(clock),
            .enable(nStallD),
            .D(PCF),
            .Q(PCD)
        );
    
    register_n PCnextFD
        (
            .reset(reset),
            .clock(clock),
            .enable(nStallD),
            .D(PCnextF),
            .Q(PCnextD)
        );

endmodule
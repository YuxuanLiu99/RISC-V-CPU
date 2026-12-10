module decode_execute_pipeline_register
    (
        input [31:0] rd1D,
        output [31:0] rd1E,
        input [31:0] rd2D,
        output [31:0] rd2E,
        input [31:0] PCD,
        output [31:0] PCE,
        input [31:0] ImmExtD,
        output [31:0] ImmExtE,
        input [31:0] PCnextD,
        output [31:0] PCnextE,
        input [31:0] InstrD,
        output [31:0] InstrE,
        input reset,
        input clock,
        input FlushE
    );

    wire [31:0] RD1DE_Din;
    wire [31:0] RD2DE_Din;
    wire [31:0] ImmExtDE_Din;
    wire [31:0] InstrDE_Din;

    mux2 RD1DE_mux
        (
            .d0(rd1D),
            .d1(32'b0),
            .sel(FlushE),
            .y(RD1DE_Din)
        );
    defparam RD1DE_mux.WIDTH = 32;

    mux2 RD2DE_mux
        (
            .d0(rd2D),
            .d1(32'b0),
            .sel(FlushE),
            .y(RD2DE_Din)
        );
    defparam RD2DE_mux.WIDTH = 32;

    mux2 ImmExtDE_mux
        (
            .d0(ImmExtD),
            .d1(32'b0),
            .sel(FlushE),
            .y(ImmExtDE_Din)
        );
    defparam ImmExtDE_mux.WIDTH = 32;

    mux2 InstrDE_mux
        (
            .d0(InstrD),
            .d1(32'h13), // NOP
            .sel(FlushE),
            .y(InstrDE_Din)
        );
    defparam InstrDE_mux.WIDTH = 32;

    register_n RD1DE
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(RD1DE_Din),
            .Q(rd1E)
        );
    
    register_n RD2DE
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(RD2DE_Din),
            .Q(rd2E)
        );
    
    register_n PCDE
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(PCD),
            .Q(PCE)
        );
    
    register_n ImmExtDE
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(ImmExtDE_Din),
            .Q(ImmExtE)
        );
    
    register_n PCnextDE
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(PCnextD),
            .Q(PCnextE)
        );
    
    register_n InstrDE
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(InstrDE_Din),
            .Q(InstrE)
        );
    
endmodule
module execute_memory_pipeline_register
    (
        input [31:0] WriteDataE,
        output [31:0] WriteDataM,
        input [31:0] ResultE,
        output [31:0] ResultM,
        input [31:0] PCtargetE,
        output [31:0] PCtargetM,
        input [31:0] PCnextE,
        output [31:0] PCnextM,
        input [31:0] InstrE,
        output [31:0] InstrM,
        input reset,
        input clock
    );

    register_n WriteDataEM
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(WriteDataE),
            .Q(WriteDataM)
        );
    
    register_n ALUResultEM
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(ResultE),
            .Q(ResultM)
        );

    register_n PCtargetEM
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(PCtargetE),
            .Q(PCtargetM)
        );
    
    register_n PCnextEM
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(PCnextE),
            .Q(PCnextM)
        );

    register_n InstrEM
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(InstrE),
            .Q(InstrM)
        );

endmodule
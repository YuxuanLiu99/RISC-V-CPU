module memory_write_pipeline_register
    (
        input [31:0] ReadDataOutM,
        output [31:0] ReadDataOutW,
        input [31:0] ResultM,
        output [31:0] ResultW,
        input [31:0] PCtargetM,
        output [31:0] PCtargetW,
        input [31:0] PCnextM,
        output [31:0] PCnextW,
        input [31:0] InstrM,
        output [31:0] InstrW,
        input reset,
        input clock
    );

    register_n ReadDataOutMW
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(ReadDataOutM),
            .Q(ReadDataOutW)
        );
    
    register_n ALUResultMW
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(ResultM),
            .Q(ResultW)
        );
    
    register_n PCtargetMW
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(PCtargetM),
            .Q(PCtargetW)
        );
    
    register_n PCnextMW
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(PCnextM),
            .Q(PCnextW)
        );

    register_n InstrMW
        (
            .reset(reset),
            .clock(clock),
            .enable(1'b1),
            .D(InstrM),
            .Q(InstrW)
        );

endmodule
module hazards
    (
        input [4:0] rs1D,
        input [4:0] rs2D,
        input [4:0] rdE,
        input PCSrcE,
        input readsRs1,
        input readsRs2,
        input isLoad,
        output StallF,
        output StallD,
        output FlushD,
        output FlushE
    );

    wire rs1Hazard;
    wire rs2Hazard;
    wire lwStall;

    assign StallF = lwStall;
    assign StallD = lwStall;
    assign FlushD = PCSrcE;
    assign FlushE = lwStall | PCSrcE;
    assign rs1Hazard = (rs1D == rdE) & readsRs1;
    assign rs2Hazard = (rs2D == rdE) & readsRs2;
    assign lwStall = isLoad & (rs1Hazard | rs2Hazard);

endmodule
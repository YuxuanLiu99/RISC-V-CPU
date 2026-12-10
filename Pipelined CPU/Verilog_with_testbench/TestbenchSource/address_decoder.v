module address_decoder
(
    input MemWrite,
    input [31:0] Addr,
    output RAM_CS,
    output RAM_WE,
    output ROM_CS
);

    // 1st method:
    // wire isROM;
    // assign isROM = ((Addr >= 32'h00000000) && (Addr <= 32'h00001fff)); // ROM address range: 0x00000000 - 0x00001FFF
    // wire isRAM;
    // assign isRAM = ((Addr >= 32'h00002000) && (Addr <= 32'h00002fff)); // RAM address range: 0x20000000 - 0x00002FFF

    // 2nd method:
    reg isROM;
    reg isRAM;

    always @(Addr)
        casez(Addr)
            32'b00000000_00000000_000?????_????????: //ROM
            begin
                isROM <= 1;
                isRAM <= 0;
            end
            32'b00000000_00000000_0010????_????????: //RAM
            begin
                isROM <= 0;
                isRAM <= 1;
            end
            default: begin
                isROM <= 0;
                isRAM <= 0;
            end
        endcase

    assign ROM_CS = isROM & ~MemWrite; // read from ROM
    assign RAM_WE = isRAM & MemWrite; // write to RAM
    assign RAM_CS = isRAM; // RAM is selected for both read and write

endmodule
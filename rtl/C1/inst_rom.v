`timescale 1ns / 1ps
module inst_rom(
    input  wire [9:0]  addr,
    output wire [31:0] inst
);
    integer i;
    reg [31:0] inst_reg [0:1023];

    initial begin
        for (i = 0; i < 1024; i = i + 1)
            inst_reg[i] = 32'b0;
        $readmemh("D:/C1/inst.txt", inst_reg);
    end

    assign inst = inst_reg[addr];
endmodule

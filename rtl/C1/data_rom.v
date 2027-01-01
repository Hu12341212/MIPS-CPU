`timescale 1ns / 1ps
module data_rom(
  input wire clk,
  input wire we,
  input wire [9:0]addr,
  input wire [31:0]wdata,
  output wire [31:0]read_data
    );
    integer i;
    reg [31:0] mem[0:1023];
    initial begin
      for(i=0;i<1024;i=i+1)
      mem[i]=32'b0;
    end
    assign read_data=mem[addr];
    always@(posedge clk)begin
      if(we)
      mem[addr]<=wdata;
    end
endmodule

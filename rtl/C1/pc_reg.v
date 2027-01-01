`timescale 1ns / 1ps
module pc_reg(
  input wire clk,
  input wire rst_n,
  input wire en,
  input wire [31:0]next_pc,
  output reg [31:0]pc
    );
    always@(posedge clk or negedge rst_n)begin
    if(!rst_n)
      pc<=32'b0;
    else if(en)
      pc<=next_pc;
    end
endmodule

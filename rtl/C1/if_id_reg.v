`timescale 1ns / 1ps
module if_id_reg(
  input wire clk,
  input wire rst_n,
  input wire flush,
  input wire stall,
  input wire [31:0] pc_d,inst_d,
  output reg [31:0] pc_q,inst_q
    );
    always @(posedge clk or negedge rst_n)begin
      if(!rst_n)begin
        pc_q<=32'b0;
        inst_q<=32'b0;
      end
      else if(flush)begin
        pc_q<=32'b0;
        inst_q<=32'b0;
      end
      else if(!stall)begin
        pc_q<=pc_d;
        inst_q<=inst_d;
      end
    end
endmodule

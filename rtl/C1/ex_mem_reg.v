`timescale 1ns / 1ps
module ex_mem_reg(
  input wire clk,rst_n,
  input wire mem_to_reg_d,mem_write_d,reg_write_d,
  input wire [31:0] write_data_d,
  input wire [31:0] store_data_d,
  input wire [31:0] pc_d,
  input wire [4:0] write_addr_d,
  output reg mem_to_reg_q,mem_write_q,reg_write_q,
  output reg [31:0] write_data_q,
  output reg [31:0] store_data_q,
  output reg [31:0] pc_q,
  output reg [4:0] write_addr_q
    );
    always@(posedge clk or negedge rst_n)begin
    if(!rst_n)begin
      write_addr_q<=5'b0;
      write_data_q<=32'b0;
      store_data_q<=32'b0;
      pc_q<=32'b0;
      mem_to_reg_q<=1'b0;
      mem_write_q<=1'b0;
      reg_write_q<=1'b0;
    end
    else begin
      write_addr_q<=write_addr_d;
      write_data_q<=write_data_d;
      store_data_q<=store_data_d;
      pc_q<=pc_d;
      mem_to_reg_q<=mem_to_reg_d;
      mem_write_q<=mem_write_d;
      reg_write_q<=reg_write_d;
    end
  end
endmodule

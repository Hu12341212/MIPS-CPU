`timescale 1ns / 1ps
module mem_wb_reg(
  input wire clk,rst_n,
  input wire reg_write_d,
  input wire [4:0] write_addr_d,
  input wire [31:0] pc_d,
  input wire [31:0] write_data_d,
  output reg reg_write_q,
  output reg [4:0] write_addr_q,
  output reg [31:0] pc_q,
  output reg [31:0] write_data_q
    );
    always@(posedge clk or negedge rst_n)begin
        if(!rst_n)begin
            reg_write_q<=1'b0;
            pc_q<=32'b0;
            write_data_q<=32'b0;
            write_addr_q<=5'b0;
        end
        else begin
            reg_write_q<=reg_write_d;
            pc_q<=pc_d;
            write_data_q<=write_data_d;
            write_addr_q<=write_addr_d;
        end
    end
endmodule

`timescale 1ns / 1ps
module id_ex_reg(
  input wire clk,rst_n,
  input wire flush,
  input wire alu_src_d,mem_to_reg_d,mem_write_d,reg_write_d,
  input wire [3:0] alu_op_d,
  input wire [4:0] rs_d,rt_d,
  input wire [4:0] write_addr_d,
  input wire [4:0] shamt_d,
  input wire [31:0 ] pc_d,
  input wire [31:0] imm_d,
  input wire [31:0] read_data1_d,read_data2_d,
  output reg alu_src_q,mem_to_reg_q,mem_write_q,reg_write_q,
  output reg [3:0] alu_op_q,
  output reg [4:0] rs_q,rt_q,
  output reg [4:0] write_addr_q,
  output reg [4:0] shamt_q,
  output reg [31:0] pc_q,
  output reg [31:0] imm_q,
  output reg [31:0] read_data1_q,read_data2_q
    );
    always@(posedge clk or negedge rst_n)begin
      if(!rst_n)begin
        mem_to_reg_q<=1'b0;
        mem_write_q<=1'b0;
        reg_write_q<=1'b0;
        alu_src_q<=1'b0;
        alu_op_q<=4'b0;
        read_data1_q<=32'b0;
        read_data2_q<=32'b0;
        pc_q<=32'b0;
        rs_q<=5'b0;
        rt_q<=5'b0;
        write_addr_q<=5'b0;
        imm_q<=32'b0;
        shamt_q<=5'b0;
      end
      else if(flush)begin
        mem_to_reg_q<=1'b0;
        mem_write_q<=1'b0;
        reg_write_q<=1'b0;
        alu_src_q<=1'b0;
        alu_op_q<=4'b0;
        read_data1_q<=32'b0;
        read_data2_q<=32'b0;
        pc_q<=32'b0;
        rs_q<=5'b0;
        rt_q<=5'b0;
        write_addr_q<=5'b0;
        imm_q<=32'b0;
        shamt_q<=5'b0;
      end
      else begin
        pc_q<=pc_d;
        rs_q<=rs_d;
        rt_q<=rt_d;
        read_data1_q<=read_data1_d;
        read_data2_q<=read_data2_d;
        write_addr_q<=write_addr_d;
        shamt_q<=shamt_d;
        imm_q<=imm_d;
        alu_op_q<=alu_op_d;
        alu_src_q<=alu_src_d;
        mem_to_reg_q<=mem_to_reg_d;
        mem_write_q<=mem_write_d;
        reg_write_q<=reg_write_d;
      end
    end        
endmodule

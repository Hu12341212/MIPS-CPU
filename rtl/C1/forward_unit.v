`timescale 1ns / 1ps
module forward_unit(
  input wire ex_mem_mem_to_reg,ex_mem_reg_write,mem_wb_reg_write,
  input wire [4:0] ex_mem_write_addr,mem_wb_write_addr,
  input wire [4:0] id_ex_rs,id_ex_rt,
  output reg [1:0] forward_a,forward_b
    );
    always@(*)begin
      if(!ex_mem_mem_to_reg&&ex_mem_reg_write&&ex_mem_write_addr!=5'b0&&ex_mem_write_addr==id_ex_rs)
      forward_a=2'b10;
      else if(mem_wb_reg_write&&mem_wb_write_addr!=5'b0&&mem_wb_write_addr==id_ex_rs)
      forward_a=2'b01;
      else
      forward_a=2'b00;
      if(!ex_mem_mem_to_reg&&ex_mem_reg_write&&ex_mem_write_addr!=5'b0&&ex_mem_write_addr==id_ex_rt)
      forward_b=2'b10;
      else if(mem_wb_reg_write&&mem_wb_write_addr!=5'b0&&mem_wb_write_addr==id_ex_rt)
      forward_b=2'b01;
      else 
      forward_b=2'b00;
    end
endmodule

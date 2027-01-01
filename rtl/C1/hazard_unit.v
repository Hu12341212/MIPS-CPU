`timescale 1ns / 1ps
module hazard_unit(
  input wire [4:0]if_id_rs,if_id_rt,
  input wire [4:0] id_ex_write_addr,
  input wire id_ex_mem_to_reg,
  output wire stall
    );
    assign stall=id_ex_mem_to_reg&&
                 (if_id_rs==
    id_ex_write_addr||
                  if_id_rt==
    id_ex_write_addr)&&
                 (id_ex_write_addr!=
     5'b0);
endmodule

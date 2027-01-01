`timescale 1ns / 1ps
module alu(
  input wire [3:0]alu_op,
  input wire [4:0]shamt,
  input wire [31:0]alu_a,alu_b,
  output reg [31:0]alu_result
    );
    always @(*)begin
        case(alu_op)
            4'b0000:alu_result=alu_a+alu_b;
            4'b0001:alu_result=alu_a-alu_b;
            4'b0010:alu_result=alu_a&alu_b;
            4'b0011:alu_result=alu_a|alu_b;
            4'b0100:alu_result=alu_a^alu_b;
            4'b0101:alu_result=($signed(alu_a)<$signed(alu_b))?32'b1:32'b0;
            4'b0110:alu_result=alu_b<<shamt;
            4'b0111:alu_result=alu_b>>shamt;
            default:alu_result=32'b0;
        endcase
    end           
endmodule

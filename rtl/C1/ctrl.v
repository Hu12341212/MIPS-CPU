`timescale 1ns / 1ps
module ctrl(
    input wire [31:0]inst,
    output reg [3:0]alu_op,
    output reg reg_dst,reg_write,alu_src,mem_write,mem_to_reg,branch,jump
    );
    wire [5:0] opcode=inst[31:26];
    wire [5:0] funct=inst[5:0];
    always @(*) begin
        alu_op=0;
        reg_dst=0;
        reg_write=0;
        alu_src=0;
        mem_write=0;
        mem_to_reg=0;branch=0;
        jump=0;
        case (opcode)
            6'b000000:begin
            reg_dst=1; alu_src=0; reg_write=1;
            case (funct)
                6'b100000:alu_op=4'b0000;   //add
                6'b100001:alu_op=4'b0000;   //addu
                6'b100010:alu_op=4'b0001;   //sub
                6'b100100:alu_op=4'b0010;   //and
                6'b100101:alu_op=4'b0011;   //or
                6'b100110:alu_op=4'b0100;   // xor
                6'b101010:alu_op=4'b0101;   // slt
                6'b000000:alu_op=4'b0110;   // sll
                6'b000010:alu_op=4'b0111;   // srl 
                default: ;
            endcase
            end
            6'b001000:begin
            reg_write=1;
            reg_dst=0;
            alu_src=1;
            alu_op=4'b0000; 
            end                               //addi
            6'b100011:begin
            mem_to_reg=1;
            reg_dst=0;
            reg_write=1;
            alu_src=1;
            alu_op=4'b0000;
            end                              //lw
            6'b101011:begin
            mem_write=1;
            alu_src=1;
            alu_op=4'b0000;
            end                              //sw
            6'b000100:begin                     
            branch=1;
            end                              //beq
            6'b000101:begin                    
            branch=1;
            end                              //bne
            6'b000010:begin                 
            jump=1;
            end                              //j 
            6'b001101:begin
            alu_src=1;
            reg_write=1;
            alu_op=4'b0011;
            end
        endcase
    end
endmodule

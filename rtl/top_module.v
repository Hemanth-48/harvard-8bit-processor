// Top-level file. Every module of the processor lives in its own file in this folder and is pulled in below,
// so simulation/synthesis scripts that read only top_module.v keep working (include search path = this rtl/ folder).
`include "data_memory.v"
`include "decode.v"
`include "fetch.v"
`include "register2.v"
`include "write_back.v"
`include "alu.v"
`include "b8_log_left_shifter.v"
`include "b8_log_right_shifter.v"
`include "full_adder.v"
`include "half_adder.v"
`include "mux2_4_to_1.v"
`include "mux2_to_1.v"
`include "mux_4_to_1.v"
`include "nand_g.v"
`include "neg.v"
`include "stage.v"
`include "mux_2_to_1.v"
`include "non_restor_divi_algor.v"
`include "nor_g.v"
`include "not_g.v"
`include "or_g.v"
`include "recursive_cla.v"
`include "recursive_cla_subtractor.v"
`include "csa_1.v"
`include "csa_2.v"
`include "csa_3.v"
`include "csa_4.v"
`include "cla_16bit.v"
`include "wallace_tree.v"
`include "xnor_g.v"
`include "xor_g.v"

////////////////////////////
module top_module(ip_32, write_en, clk, reset,output11,output22);

input [31:0] ip_32;
input clk, reset, write_en;
output[7:0] output11,output22;

// ---------------- FETCH ----------------
wire [31:0] instr_out;
wire [5:0] prog_count;

fetch f1(
    .write_en(write_en),
    .instr_in(ip_32),
    .instr_out(instr_out),
    .prog_count(prog_count),
    .clk(clk),
    .reset(reset)
);

// ---------------- DECODE ----------------
wire [4:0] read_ad1, read_ad2;

decode d1(
    .ip_32(instr_out),
    .read_ad1(read_ad1),
    .read_ad2(read_ad2)
);

// ---------------- REGISTER FILE ----------------
wire [7:0] A, B;

wire [4:0] write_ip1, write_ip2;
wire [7:0] write_data1, write_data2;
wire write_en1, write_en2;

register2 rf(
    .read_ip(read_ad1),
    .read_ip1(read_ad2),

    .write_en(write_en1),
    .write_en1(write_en2),

    .write_ip(write_ip1),
    .write_ip1(write_ip2),

    .data_ip(write_data1),
    .data_ip1(write_data2),

    .data_op(A),
    .data_op1(B),

    .clk(clk),
    .reset(reset)
);

// ---------------- ALU ----------------
wire [15:0] alu_out;

alu alu1(
    .ip_32(instr_out),
    .a(A),
    .b(B),
    .o(alu_out),
    .clk(clk),     // FIX: alu declares clk/reset inputs that were left unconnected (floating 'z' inputs, synthesis/lint warnings)
    .reset(reset)  // FIX: connected (they are not used inside alu, so behaviour is unchanged)
);

// ---------------- WRITE BACK ----------------
wire [7:0] mem_write_address;

write_back wb1(
    .clk(clk),
    .instruction(instr_out),

    .output1(alu_out[7:0]),
    .output2(alu_out[15:8]),

    .reg_data_in(A),   // FIX: was B. For STORE and register-MOV, decode puts the Rsrc field (instr[4:0]) on read_ad1 => A;
                       // B reads register R0 (read_ad2 = 0), so the old code stored/moved R0 instead of Rsrc.

    .data_out1(write_data1),
    .data_out2(write_data2),

    .write_enable1(write_en1),
    .write_enable2(write_en2),

    .write_address1(write_ip1),
    .write_address2(write_ip2),

    .write_address(mem_write_address),
    .reset(reset)      // FIX: write_back.reset was left unconnected (floating) and feeds data_memory.reset; connected to the top-level reset
);
assign output11=alu_out[15:8];
assign output22=alu_out[7:0];
endmodule

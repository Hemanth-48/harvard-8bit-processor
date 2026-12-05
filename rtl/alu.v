///////////////////////////////////////////////

module alu(ip_32,a,b,o,clk,reset);

input [7:0] a,b;
input [31:0] ip_32;
input clk,reset;

output reg [15:0] o;

wire [5:0] opcode = ip_32[31:26];

// wires for module outputs
wire [7:0] add_out, sub_out, neg_out,b_8_lout,b_8_rout,div_r,div_q;
wire [15:0] mul_out;
wire [7:0] or_out, xor_out, nand_out, nor_out, xnor_out, not_out;
wire carry;

// Instantiate modules OUTSIDE
recursive_cla add1(a,b,add_out,carry);
recursive_cla_subtractor sub1(b,a,sub_out); // FIX: operands swapped (was sub1(a,b,...)). a=Rsrc1, b=Rsrc2 and the spec
                                            // defines SUB as Rdst1 = Rsrc2 - Rsrc1, but the old order computed Rsrc1 - Rsrc2.
neg neg1(a,neg_out);
wallace_tree mul1(a,b,mul_out);
b8_log_left_shifter b_8_l(b,a[2:0],b_8_lout); // FIX: operands swapped (was (a,b[2:0],...)). Spec: Rdst1 = Rsrc2 << Rsrc1,
                                              // i.e. data=b (Rsrc2), shift amount=a (Rsrc1). The old order shifted Rsrc1 by Rsrc2.
b8_log_right_shifter b_8_r(b,a[2:0],b_8_rout); // FIX: operands swapped, same reason as the left shifter (spec: Rsrc2 >> Rsrc1).
or_g or1(a,b,or_out);
xor_g xor1(a,b,xor_out);
nand_g nand1(a,b,nand_out);
nor_g nor1(a,b,nor_out);
xnor_g xnor1(a,b,xnor_out);
not_g not1(a,not_out);
non_restor_divi_algor div(a[6:0],b,div_r,div_q);
always @(*) begin
    o = 16'b0;

    case(opcode)

        6'b000100: begin
            o[7:0] = add_out;
        end

        6'b000101: begin
            o[7:0] = sub_out;
        end

        6'b000110: begin
            o[7:0] = neg_out;
        end

        6'b000111: begin
            o = mul_out;
        end

        6'b001001: begin
            o[7:0] = or_out;
        end

        6'b001010: begin
            o[7:0] = xor_out;
        end

        6'b001011: begin
            o[7:0] = nand_out;
        end

        6'b001100: begin
            o[7:0] = nor_out;
        end

        6'b001101: begin
            o[7:0] = xnor_out;
        end

        6'b001110: begin
            o[7:0] = not_out;
        end
        6'b001000: begin
    o[7:0] = div_q;
end

6'b001111: begin
    o[7:0] = (|a[7:3]) ? 8'd0 : b_8_lout; // FIX: a shift amount >= 8 must give 0 for an 8-bit logical shift; the old code used only
                                          // the low 3 bits of the amount (e.g. shift by 8 behaved like shift by 0).
end

6'b010000: begin
    o[7:0] = (|a[7:3]) ? 8'd0 : b_8_rout; // FIX: same reason as the left shift above (amount >= 8 must give 0).
end
        default: o = 16'b0;
    endcase
end

endmodule

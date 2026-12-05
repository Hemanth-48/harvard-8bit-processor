//////////////////////////////////////////
module xnor_g(a,b,o);
input [7:0]a,b;
output [7:0] o;
assign o=~(a^b);
endmodule

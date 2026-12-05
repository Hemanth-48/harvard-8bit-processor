/////////////////////////
module mux_4_to_1(a,s,o);

input[1:0] a,s;
output[1:0] o;
assign o[1:0] = s[0] ? (s[1] ? 2'b11 : a) : (s[1] ? a : 2'b00);

endmodule

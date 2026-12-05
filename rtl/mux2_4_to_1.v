///////////////////////
module mux2_4_to_1(a,s,o); 

input[1:0] a,s;
output o;
assign o = s[0] ? (s[1] ? 1'b1 : a[0]) : (s[1] ? a[0] : 1'b0);

endmodule

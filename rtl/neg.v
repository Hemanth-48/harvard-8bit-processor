//////////////////////////////
module neg(a,o);
input [7:0]a;
output [7:0] o;
assign o=~a+1;
endmodule

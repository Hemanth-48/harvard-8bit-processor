///////////////////////////////////
module mux2_to_1(a,b,c,d);
input a,b,c;
output d;
assign d=c? b:a;
endmodule

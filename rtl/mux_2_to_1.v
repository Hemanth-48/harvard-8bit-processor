module mux_2_to_1(a,b,r);

input [7:0] a,b;
output [7:0] r;

wire [7:0]c,a2; 
half_adder h1(.x(a[0]),.y(b[0]),.s(a2[0]),.c(c[0]));
full_adder f1(.x(a[1]),.y(b[1]),.z(c[0]),.s(a2[1]),.c(c[1]));
full_adder f2(.x(a[2]),.y(b[2]),.z(c[1]),.s(a2[2]),.c(c[2]));
full_adder f3(.x(a[3]),.y(b[3]),.z(c[2]),.s(a2[3]),.c(c[3]));
full_adder f4(.x(a[4]),.y(b[4]),.z(c[3]),.s(a2[4]),.c(c[4]));
full_adder f5(.x(a[5]),.y(b[5]),.z(c[4]),.s(a2[5]),.c(c[5]));
full_adder f6(.x(a[6]),.y(b[6]),.z(c[5]),.s(a2[6]),.c(c[6]));
full_adder f7(.x(a[7]),.y(b[7]),.z(c[6]),.s(a2[7]),.c(c[7]));

assign r= a[7]? a2:a;
endmodule

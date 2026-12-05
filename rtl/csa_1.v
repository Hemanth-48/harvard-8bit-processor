///////////////////////////////////////////////////

// module full_adder(x,y,z,s,c);

// input x,y,z;
// output s,c;
// assign s= x^y^z;
// assign c= (x&y) |(y&z) |(x&z);

// endmodule

// module half_adder(x,y,s,c);

// input x,y;
// output s,c;
// assign s= x^y;
// assign c= (x&y);

// endmodule

module csa_1(x,y,z,s,c);

input [7:0] x,y,z;
output [9:0] s;
output [7:0] c;

assign s[0] = x[0];

half_adder h1(.x(x[1]),.y(y[0]),.s(s[1]),.c(c[0]));

full_adder f1(.x(x[2]),.y(y[1]),.z(z[0]),.s(s[2]),.c(c[1]));
full_adder f2(.x(x[3]),.y(y[2]),.z(z[1]),.s(s[3]),.c(c[2]));
full_adder f3(.x(x[4]),.y(y[3]),.z(z[2]),.s(s[4]),.c(c[3]));
full_adder f4(.x(x[5]),.y(y[4]),.z(z[3]),.s(s[5]),.c(c[4]));
full_adder f5(.x(x[6]),.y(y[5]),.z(z[4]),.s(s[6]),.c(c[5]));
full_adder f6(.x(x[7]),.y(y[6]),.z(z[5]),.s(s[7]),.c(c[6]));

half_adder h2(.x(y[7]),.y(z[6]),.s(s[8]),.c(c[7]));

assign s[9] = z[7];


endmodule

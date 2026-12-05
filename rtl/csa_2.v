module csa_2(x,y,z,s,c);


input [9:0] x,z;
input [7:0] y;
output [12:0] s;
output [7:0] c;

assign s[0]= x[0];
assign s[1]= x[1];
half_adder h3(.x(x[2]),.y(y[0]),.s(s[2]),.c(c[0]));
full_adder f7(.x(x[3]),.y(y[1]),.z(z[0]),.s(s[3]),.c(c[1]));
full_adder f8(.x(x[4]),.y(y[2]),.z(z[1]),.s(s[4]),.c(c[2]));
full_adder f9(.x(x[5]),.y(y[3]),.z(z[2]),.s(s[5]),.c(c[3]));
full_adder f10(.x(x[6]),.y(y[4]),.z(z[3]),.s(s[6]),.c(c[4]));
full_adder f11(.x(x[7]),.y(y[5]),.z(z[4]),.s(s[7]),.c(c[5]));
full_adder f12(.x(x[8]),.y(y[6]),.z(z[5]),.s(s[8]),.c(c[6]));
full_adder f13(.x(x[9]),.y(y[7]),.z(z[6]),.s(s[9]),.c(c[7]));

assign s[10]=z[7];
assign s[11]=z[8];
assign s[12]=z[9];

endmodule

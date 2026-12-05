module csa_3(x,y,z,s,c);

input [12:0]x;
input [7:0]y;
input[9:0]z;
output[14:0]s;
output[9:0]c;

assign s[0]=x[0];
assign s[1]=x[1];
assign s[2]=x[2];

half_adder h4(.x(x[3]),.y(y[0]),.s(s[3]),.c(c[0]));
half_adder h5(.x(x[4]),.y(y[1]),.s(s[4]),.c(c[1]));

full_adder f14(.x(x[5]),.y(y[2]),.z(z[0]),.s(s[5]),.c(c[2]));
full_adder f15(.x(x[6]),.y(y[3]),.z(z[1]),.s(s[6]),.c(c[3]));
full_adder f16(.x(x[7]),.y(y[4]),.z(z[2]),.s(s[7]),.c(c[4]));
full_adder f17(.x(x[8]),.y(y[5]),.z(z[3]),.s(s[8]),.c(c[5]));
full_adder f18(.x(x[9]),.y(y[6]),.z(z[4]),.s(s[9]),.c(c[6]));
full_adder f19(.x(x[10]),.y(y[7]),.z(z[5]),.s(s[10]),.c(c[7]));

half_adder h6(.x(x[11]),.y(z[6]),.s(s[11]),.c(c[8]));
half_adder h7(.x(x[12]),.y(z[7]),.s(s[12]),.c(c[9]));

assign s[13]=z[8];
assign s[14]=z[9];
endmodule

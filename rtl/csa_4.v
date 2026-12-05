module csa_4(x,y,z,s,c);

input [14:0]x;
input [9:0]y;
input[7:0]z;
output[14:0]s;
output[10:0]c;

assign s[0]=x[0];
assign s[1]=x[1];
assign s[2]=x[2];
assign s[3]=x[3];

half_adder h8(.x(x[4]),.y(y[0]),.s(s[4]),.c(c[0]));
half_adder h9(.x(x[5]),.y(y[1]),.s(s[5]),.c(c[1]));
half_adder h10(.x(x[6]),.y(y[2]),.s(s[6]),.c(c[2]));

full_adder f20(.x(x[7]),.y(y[3]),.z(z[0]),.s(s[7]),.c(c[3]));
full_adder f21(.x(x[8]),.y(y[4]),.z(z[1]),.s(s[8]),.c(c[4]));
full_adder f22(.x(x[9]),.y(y[5]),.z(z[2]),.s(s[9]),.c(c[5]));
full_adder f23(.x(x[10]),.y(y[6]),.z(z[3]),.s(s[10]),.c(c[6]));
full_adder f24(.x(x[11]),.y(y[7]),.z(z[4]),.s(s[11]),.c(c[7]));
full_adder f25(.x(x[12]),.y(y[8]),.z(z[5]),.s(s[12]),.c(c[8]));
full_adder f26(.x(x[13]),.y(y[9]),.z(z[6]),.s(s[13]),.c(c[9]));

half_adder h11(.x(x[14]),.y(z[7]),.s(s[14]),.c(c[10]));

endmodule

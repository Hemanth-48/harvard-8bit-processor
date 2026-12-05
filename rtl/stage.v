///////////////////////

module stage(a,q,m,a2,q2);

input [7:0] a,q,m;
output [7:0] a2,q2;
wire [7:0] mr;
assign mr=8'b1+~m;
wire [7:0]  a1,q1,m1;


assign a1 = {a[6:0], q[7]};
assign q1 = {q[6:0], 1'b0};

assign m1 = (a[7] == 1'b0) ? mr : m; 

wire[7:0] c;
half_adder h1(.x(a1[0]),.y(m1[0]),.s(a2[0]),.c(c[0]));
full_adder f1(.x(a1[1]),.y(m1[1]),.z(c[0]),.s(a2[1]),.c(c[1]));
full_adder f2(.x(a1[2]),.y(m1[2]),.z(c[1]),.s(a2[2]),.c(c[2]));
full_adder f3(.x(a1[3]),.y(m1[3]),.z(c[2]),.s(a2[3]),.c(c[3]));
full_adder f4(.x(a1[4]),.y(m1[4]),.z(c[3]),.s(a2[4]),.c(c[4]));
full_adder f5(.x(a1[5]),.y(m1[5]),.z(c[4]),.s(a2[5]),.c(c[5]));
full_adder f6(.x(a1[6]),.y(m1[6]),.z(c[5]),.s(a2[6]),.c(c[6]));
full_adder f7(.x(a1[7]),.y(m1[7]),.z(c[6]),.s(a2[7]),.c(c[7]));

assign q2 = (a2[7] == 1'b0) ? {q1[7:1],1'b1} : {q1[7:1],1'b0};

endmodule

module non_restor_divi_algor(d,dd,r,q);

input [6:0] d;
input [7:0] dd;
output [7:0] r,q;
wire [7:0] m;

assign m={1'b0,d};
wire[7:0] aa0,dd0,aa1,dd1,aa2,dd2,aa3,dd3,aa4,dd4,aa5,dd5,aa6,dd6,aa7,dd7;
stage s0(.a(8'd0),.q(dd),.m(m),.a2(aa0),.q2(dd0));
stage s1(.a(aa0),.q(dd0),.m(m),.a2(aa1),.q2(dd1));
stage s2(.a(aa1),.q(dd1),.m(m),.a2(aa2),.q2(dd2));
stage s3(.a(aa2),.q(dd2),.m(m),.a2(aa3),.q2(dd3));
stage s4(.a(aa3),.q(dd3),.m(m),.a2(aa4),.q2(dd4));
stage s5(.a(aa4),.q(dd4),.m(m),.a2(aa5),.q2(dd5));
stage s6(.a(aa5),.q(dd5),.m(m),.a2(aa6),.q2(dd6));
stage s7(.a(aa6),.q(dd6),.m(m),.a2(aa7),.q2(dd7));

// mux_2_to_1 m1(.a(aa7),.b(m),.r(r));

wire [7:0] r_corr;
mux_2_to_1 m1(.a(aa7), .b(m), .r(r_corr));

assign r = (d == 0) ? dd   : r_corr;
assign q = (d == 0) ? 8'hFF : dd7;

//  assign q=dd7;
endmodule

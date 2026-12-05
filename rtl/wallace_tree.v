module wallace_tree(a,b,o);

input [7:0] a,b;
output[15:0] o;
wire [7:0] p0,p1,p2,p3,p4,p5,p6,p7;

assign p0[0]=a[0]&b[0];
assign p0[1]=a[1]&b[0];
assign p0[2]=a[2]&b[0];
assign p0[3]=a[3]&b[0];
assign p0[4]=a[4]&b[0];
assign p0[5]=a[5]&b[0];
assign p0[6]=a[6]&b[0];
assign p0[7]=a[7]&b[0];

assign p1[0]=a[0]&b[1];
assign p1[1]=a[1]&b[1];
assign p1[2]=a[2]&b[1];
assign p1[3]=a[3]&b[1];
assign p1[4]=a[4]&b[1];
assign p1[5]=a[5]&b[1];
assign p1[6]=a[6]&b[1];
assign p1[7]=a[7]&b[1];

assign p2[0]=a[0]&b[2];
assign p2[1]=a[1]&b[2];
assign p2[2]=a[2]&b[2];
assign p2[3]=a[3]&b[2];
assign p2[4]=a[4]&b[2];
assign p2[5]=a[5]&b[2];
assign p2[6]=a[6]&b[2];
assign p2[7]=a[7]&b[2];

assign p3[0]=a[0]&b[3];
assign p3[1]=a[1]&b[3];
assign p3[2]=a[2]&b[3];
assign p3[3]=a[3]&b[3];
assign p3[4]=a[4]&b[3];
assign p3[5]=a[5]&b[3];
assign p3[6]=a[6]&b[3];
assign p3[7]=a[7]&b[3];

assign p4[0]=a[0]&b[4];
assign p4[1]=a[1]&b[4];
assign p4[2]=a[2]&b[4];
assign p4[3]=a[3]&b[4];
assign p4[4]=a[4]&b[4];
assign p4[5]=a[5]&b[4];
assign p4[6]=a[6]&b[4];
assign p4[7]=a[7]&b[4];

assign p5[0]=a[0]&b[5];
assign p5[1]=a[1]&b[5];
assign p5[2]=a[2]&b[5];
assign p5[3]=a[3]&b[5];
assign p5[4]=a[4]&b[5];
assign p5[5]=a[5]&b[5];
assign p5[6]=a[6]&b[5];
assign p5[7]=a[7]&b[5];

assign p6[0]=a[0]&b[6];
assign p6[1]=a[1]&b[6];
assign p6[2]=a[2]&b[6];
assign p6[3]=a[3]&b[6];
assign p6[4]=a[4]&b[6];
assign p6[5]=a[5]&b[6];
assign p6[6]=a[6]&b[6];
assign p6[7]=a[7]&b[6];

assign p7[0]=a[0]&b[7];
assign p7[1]=a[1]&b[7];
assign p7[2]=a[2]&b[7];
assign p7[3]=a[3]&b[7];
assign p7[4]=a[4]&b[7];
assign p7[5]=a[5]&b[7];
assign p7[6]=a[6]&b[7];
assign p7[7]=a[7]&b[7];

//1st stage

wire [9:0] s1,s2;
wire [7:0] c1,c2;


csa_1 cc1(.x(p0),.y(p1),.z(p2),.s(s1),.c(c1));
csa_1 cc2(.x(p3),.y(p4),.z(p5),.s(s2),.c(c2));


//2nd stage

wire [12:0] s3;
wire [7:0] c3;

csa_2 cc3(.x(s1),.y(c1),.z(s2),.s(s3),.c(c3));

wire [9:0] s4;
wire[7:0] c4;
csa_1 cc4(.x(c2),.y(p6),.z(p7),.s(s4),.c(c4));

// 3rd stage

wire [14:0]s5;
wire [9:0]c5;

csa_3 cc5(.x(s3),.y(c3),.z(s4),.s(s5),.c(c5));

//4th stage

wire[14:0] s6;
wire[10:0] c6;

csa_4 cc6(.x(s5),.y(c5),.z(c4),.s(s6),.c(c6));

wire [15:0] sum;
wire carry_out;
 
wire [15:0] carry_op, sum_op;

assign sum_op   = {1'b0, s6};       
assign carry_op = { c6, 5'b0};  
    
cla_16bit cla_1 (
    .A(sum_op),
    .B(carry_op),
   
    .Sum(o)
 );



endmodule

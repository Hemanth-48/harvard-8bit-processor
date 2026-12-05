/////////////////////////////////////

module recursive_cla_subtractor(a,c,diff);

input [7:0] a,c;
output[7:0] diff;
// output carry;
wire[17:0] kpg;
wire[7:0] b;
assign b= ~c+1;

assign kpg[1:0] = 2'b00;
assign kpg[3:2] = {a[0],b[0]};
assign kpg[5:4] = {a[1],b[1]};
assign kpg[7:6] = {a[2],b[2]};
assign kpg[9:8] = {a[3],b[3]};
assign kpg[11:10] = {a[4],b[4]};
assign kpg[13:12] ={a[5],b[5]};
assign kpg[15:14] = {a[6],b[6]};
assign kpg[17:16] = {a[7],b[7]};

wire [17:0] kpg1;

assign kpg1[1:0] = kpg[1:0];
mux_4_to_1 m11(.a(kpg[1:0]),.s(kpg[3:2]),.o(kpg1[3:2]));
mux_4_to_1 m12(.a(kpg[3:2]),.s(kpg[5:4]),.o(kpg1[5:4]));
mux_4_to_1 m13(.a(kpg[5:4]),.s(kpg[7:6]),.o(kpg1[7:6]));
mux_4_to_1 m14(.a(kpg[7:6]),.s(kpg[9:8]),.o(kpg1[9:8]));
mux_4_to_1 m15(.a(kpg[9:8]),.s(kpg[11:10]),.o(kpg1[11:10]));
mux_4_to_1 m16(.a(kpg[11:10]),.s(kpg[13:12]),.o(kpg1[13:12]));
mux_4_to_1 m17(.a(kpg[13:12]),.s(kpg[15:14]),.o(kpg1[15:14]));

assign kpg1[17:16]=kpg[17:16];
wire [17:0] kpg2;
 
assign kpg2[1:0]=kpg1[1:0];
assign kpg2[3:2]=kpg1[3:2];

mux_4_to_1 m21(.a(kpg1[1:0]),.s(kpg1[5:4]),.o(kpg2[5:4]));
mux_4_to_1 m22(.a(kpg1[3:2]),.s(kpg1[7:6]),.o(kpg2[7:6]));
mux_4_to_1 m23(.a(kpg1[5:4]),.s(kpg1[9:8]),.o(kpg2[9:8]));
mux_4_to_1 m24(.a(kpg1[7:6]),.s(kpg1[11:10]),.o(kpg2[11:10]));
mux_4_to_1 m25(.a(kpg1[9:8]),.s(kpg1[13:12]),.o(kpg2[13:12]));
mux_4_to_1 m26(.a(kpg1[11:10]),.s(kpg1[15:14]),.o(kpg2[15:14]));

assign kpg2[17:16]=kpg[17:16];
wire [17:0] kpg3;

assign kpg3[1:0]=kpg2[1:0];
assign kpg3[3:2]=kpg2[3:2];
assign kpg3[5:4]=kpg2[5:4];
assign kpg3[7:6]=kpg2[7:6];

mux_4_to_1 m31(.a(kpg2[1:0]),.s(kpg2[9:8]),.o(kpg3[9:8]));
mux_4_to_1 m32(.a(kpg2[3:2]),.s(kpg2[11:10]),.o(kpg3[11:10]));
mux_4_to_1 m33(.a(kpg2[5:4]),.s(kpg2[13:12]),.o(kpg3[13:12]));
mux_4_to_1 m34(.a(kpg2[7:6]),.s(kpg2[15:14]),.o(kpg3[15:14]));

assign kpg3[17:16]=kpg2[17:16];


assign diff[0] = a[0] ^ b[0] ^ kpg3[1];
assign diff[1] = a[1] ^ b[1] ^ kpg3[3];
assign diff[2] = a[2] ^ b[2] ^ kpg3[5];
assign diff[3] = a[3] ^ b[3] ^ kpg3[7];
assign diff[4] = a[4] ^ b[4] ^ kpg3[9];
assign diff[5] = a[5] ^ b[5] ^ kpg3[11];
assign diff[6] = a[6] ^ b[6] ^ kpg3[13];
assign diff[7] = a[7] ^ b[7] ^ kpg3[15];

// mux2_4_to_1 m41(.a(kpg3[15:14]),.s(kpg3[17:16]),.o(carry));

endmodule

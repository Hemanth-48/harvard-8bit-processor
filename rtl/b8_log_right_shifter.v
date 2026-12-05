/////////////////////////////////
module b8_log_right_shifter(a,b,c);
input [7:0] a;
input[2:0] b;
output [7:0] c;
wire[7:0] w1,w2;
 
mux2_to_1 m11(a[0],a[1],b[0],w1[0]);
mux2_to_1 m12(a[1],a[2],b[0],w1[1]);
mux2_to_1 m13(a[2],a[3],b[0],w1[2]);
mux2_to_1 m14(a[3],a[4],b[0],w1[3]);
mux2_to_1 m15(a[4],a[5],b[0],w1[4]);
mux2_to_1 m16(a[5],a[6],b[0],w1[5]);
mux2_to_1 m17(a[6],a[7],b[0],w1[6]);
mux2_to_1 m18(a[7],1'b0,b[0],w1[7]);


mux2_to_1 m21(w1[0],w1[2],b[1],w2[0]);
mux2_to_1 m22(w1[1],w1[3],b[1],w2[1]);
mux2_to_1 m23(w1[2],w1[4],b[1],w2[2]);
mux2_to_1 m24(w1[3],w1[5],b[1],w2[3]);
mux2_to_1 m25(w1[4],w1[6],b[1],w2[4]);
mux2_to_1 m26(w1[5],w1[7],b[1],w2[5]);
mux2_to_1 m27(w1[6],1'b0,b[1],w2[6]);
mux2_to_1 m28(w1[7],1'b0,b[1],w2[7]);

mux2_to_1 m31(w2[0],w2[4],b[2],c[0]);
mux2_to_1 m32(w2[1],w2[5],b[2],c[1]);
mux2_to_1 m33(w2[2],w2[6],b[2],c[2]);
mux2_to_1 m34(w2[3],w2[7],b[2],c[3]);
mux2_to_1 m35(w2[4],1'b0,b[2],c[4]);
mux2_to_1 m36(w2[5],1'b0,b[2],c[5]);
mux2_to_1 m37(w2[6],1'b0,b[2],c[6]);
mux2_to_1 m38(w2[7],1'b0,b[2],c[7]);
endmodule

module data_memory(read_ad,write_en,write_ad,data_in,data_out,clk,reset);

input [7:0] read_ad;
input [7:0]write_ad, data_in;
input write_en, clk,reset;
output [7:0] data_out;

reg [7:0] memory[255:0];

always @(posedge clk)begin
    if(reset)begin
        // read_ad<=7'd0;
    end
    else if(write_en)begin
        memory[write_ad]<=data_in;
    end
end
assign data_out=memory[read_ad];
endmodule

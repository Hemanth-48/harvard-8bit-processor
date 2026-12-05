////////////////////////////////



module fetch(write_en,instr_in,instr_out,prog_count,clk,reset);

input write_en,clk,reset;
output reg [5:0] prog_count;
// input [4:0] read_ad;
input [31:0] instr_in;
output [31:0] instr_out;

reg [5:0] counter;
reg [31:0] instr_mem [0:63];
reg first_fetch;
always@(posedge clk) begin
    if(reset)begin
        // prog_count<=6'd0;
        // read_ad<=5'd0;
        counter<=6'd0;
        first_fetch<=1'd1;
    end
    else if (write_en) begin
        instr_mem[counter]<=instr_in;
        if(counter<63) // FIX: was 'counter<60'. The spec requires 64 instruction locations (0-63); the old limit
                   // stopped the write pointer at 60, so slots 61-63 could never be loaded.
        counter<=counter+1;
        first_fetch<=1'd1;

    end
    else begin
    if(first_fetch) begin
        prog_count <= 6'd0;
        first_fetch <= 1'd0;
    end
    else if(prog_count < 63) begin
        prog_count <= prog_count + 1;
    end
end
end


assign instr_out=instr_mem[prog_count];
endmodule

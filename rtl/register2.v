/////////////////////////


    module register2(
        read_ip, read_ip1,
        write_en, write_en1,
        write_ip, write_ip1,
        data_ip, data_ip1,
        data_op, data_op1,
        clk, reset
    );

    input [4:0] read_ip, read_ip1;
    input [4:0] write_ip, write_ip1;
    input [7:0] data_ip, data_ip1;
    input write_en, write_en1;
    input clk, reset;

    output [7:0] data_op, data_op1;

    reg [7:0] registers [31:0];

    // integer i;
    // initial begin
    //     for(i=0;i<32;i=i+1)
    //         registers[i] = i;
    // end

    assign data_op  = registers[read_ip];
    assign data_op1 = registers[read_ip1];

    // always @(posedge clk) begin
    //     if(write_en)
    //         registers[write_ip] <= data_ip;

    //     if(write_en1)
    //         registers[write_ip1] <= data_ip1;
    // end
    always @(posedge clk or posedge reset) begin
        if(reset) begin
            // optional reset
        end
        else begin
            if(write_en)
                registers[write_ip] <= data_ip;

            if(write_en1)
                registers[write_ip1] <= data_ip1;
        end
    end
    endmodule

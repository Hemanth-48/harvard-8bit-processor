//////////////////////////

module decode(ip_32, read_ad1, read_ad2);

input [31:0] ip_32;
output reg [4:0] read_ad1, read_ad2;

wire [5:0] opcode;
assign opcode = ip_32[31:26];

always @(*) begin
    read_ad1 = 0;
    read_ad2 = 0;

    case(opcode)

        6'b000100,6'b000101,6'b000111,6'b001000,
        6'b001001,6'b001010,6'b001011,6'b001100,
        6'b001101,6'b001111,6'b010000:
        begin
            read_ad1 = ip_32[4:0];
            read_ad2 = ip_32[9:5];
        end

        6'b000110,6'b001110:
            read_ad1 = ip_32[4:0];

        6'b000001:
            read_ad1 = ip_32[4:0];

        6'b000011:
            read_ad1 = ip_32[4:0];

    endcase
end

endmodule

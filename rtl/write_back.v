//////////////////////////////


module write_back(

    input clk,reset,
    input  [31:0] instruction,
    input  [7:0] output1,
    input  [7:0] output2,
    input  [7:0] reg_data_in,   // from register file

    output reg [7:0] data_out1,
    output reg [7:0] data_out2,

    output reg write_enable1,
    output reg write_enable2,

    output reg [4:0] write_address1,
    output reg [4:0] write_address2,

    output reg [7:0] write_address   // memory write address
);

wire [5:0] opcode;
assign opcode = instruction[31:26];

// Memory signals
reg [7:0] mem_read_address;
reg [7:0] data_write;
reg data_write_enb;

wire [7:0] mem_data_out;

always @(*) begin

    // ✅ DEFAULTS (VERY IMPORTANT)
    data_out1        = 8'd0;
    data_out2        = 8'd0;

    mem_read_address = 8'd0;

    write_address1   = 5'd0;
    write_address2   = 5'd0;

    write_address    = 8'd0;
    data_write       = 8'd0;

    write_enable1    = 0;
    write_enable2    = 0;

    data_write_enb   = 0;

    case(opcode)

    // ✅ Immediate MOV
    6'b000000: begin
        data_out1      = instruction[7:0];
        write_address1 = instruction[25:21];
        write_enable1  = 1;
    end

    // ✅ Register MOV (FIXED 🔥)
    6'b000001: begin
        data_out1      = reg_data_in;   // ✅ FIX
        write_address1 = instruction[25:21];
        write_enable1  = 1;
    end

    // ✅ LOAD
    6'b000010: begin
        mem_read_address = instruction[7:0];
        data_out1        = mem_data_out;
        write_address1   = instruction[25:21];
        write_enable1    = 1;
    end

    // ✅ STORE (FIXED clarity)
    6'b000011: begin
        write_address    = instruction[25:18]; // FIX: was instruction[7:0]. In store format (d) the destination address is in
                                               // bits [25:18]; bits [7:0] hold the Rsrc field, so the old code stored to the wrong address.
        data_write       = reg_data_in;
        data_write_enb   = 1;
    end

    // ✅ ADD / SUB / MUL / DIV (dual write)
    // FIX: only MUL (000111) produces a 16-bit result for {Rdst2,Rdst1}. ADD/SUB/DIV (000100/000101/001000) were
    // removed from this case and moved to the single-write case below, because the old code also wrote the unused
    // upper byte (always 0) into the register named by instruction[25:21], silently clearing that register (R0 in the testbench).
    6'b000111: begin
        write_address1 = instruction[20:16];
        write_address2 = instruction[25:21];

        data_out1      = output1;
        data_out2      = output2;

        write_enable1  = 1;
        write_enable2  = 1;
    end

    // ✅ Single output ALU ops
    6'b000100, // FIX: ADD moved here from the dual-write case (see note above)
    6'b000101, // FIX: SUB moved here
    6'b001000, // FIX: DIV moved here
    6'b000110,
    6'b001001,
    6'b001010,
    6'b001011,
    6'b001100,
    6'b001101,
    6'b001110,
    6'b001111,
    6'b010000: begin

        write_address1 = instruction[20:16];
        data_out1      = output1;
        write_enable1  = 1;
    end

    endcase
end

data_memory dm(mem_read_address,data_write_enb,write_address,data_write,mem_data_out,clk,reset);
endmodule

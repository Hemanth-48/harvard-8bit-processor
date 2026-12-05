// `timescale 1ns/1ps
// `include "top_module.v"
// module top_module_tb;

// // Inputs
// reg [31:0] ip_32;
// reg clk;
// reg reset;
// reg write_en;
// // Instantiate the DUT (Device Under Test)
// top_module uut (
//     .ip_32(ip_32),
// .write_en(write_en),
//     .clk(clk),
//     .reset(reset)
// );

// //---------------- CLOCK GENERATION ----------------//
// always #5 clk = ~clk;   // 10ns clock period

// //---------------- TEST SEQUENCE ----------------//
// initial
// begin
//     $dumpfile("top_module.vcd");
// $dumpvars(0,top_module_tb);
//     // Initialize
//     clk = 0;
//     reset = 1;
//     ip_32 = 32'b0;
// write_en = 1;      
//     // Apply reset
//     #10;
//     reset = 0;

// // MOV R1,#1
// ip_32 = 32'b00000000001000000000000000000001; #10;

// // MOV R2,#2
// ip_32 = 32'b00000000010000000000000000000010; #10;

// // MOV R3,#3
// ip_32 = 32'b00000000011000000000000000000011; #10;

// // MOV R4,#4
// ip_32 = 32'b00000000100000000000000000000100; #10;

// // ADD R5,R2,R1
// ip_32 = 32'b00010000000001010000000001000001; #10;

// // ADD R5,R5,R3
// ip_32 = 32'b00010000000001010000000010100011; #10;

// // ADD R5,R5,R4
// ip_32 = 32'b00010000000001010000000010100100; #10;

// // MUL R6,R5,R5
// ip_32 = 32'b00011100111001100000000010100101; #10;

// // STORE MEM[8],R6
// ip_32 = 32'b00001100001000000000000000000110; #10;

// write_en = 0; 
// #200;

// $display("RESULT REGISTER R6 = %d", uut.w1.rf.registers[6]);
// $display("RESULT MEMORY[8] = %d", uut.w1.dm.memory[8]);


//     $finish;
// end

// //---------------- MONITOR OUTPUT ----------------//
// initial begin
// $monitor("TIME=%0t | INSTR=%b | A=%d | B=%d | OUT1=%d | OUT2=%d",
// $time,
// uut.instr_out,
// uut.a,
// uut.b,
// uut.o[7:0],
// uut.o[15:0]
// );
// end

// endmodule



// `timescale 1ns/1ps
//`include "top_module.v"

module top_module_tb;

// Inputs
reg [31:0] ip_32;
reg clk;
reg reset;
reg write_en;
// localparam MOV = 6'b000000;
// localparam ADD = 6'b000100;
// localparam MUL = 6'b000111;
// localparam STORE = 6'b000011;
// Instantiate DUT
top_module uut (
    .ip_32(ip_32),
    .write_en(write_en),
    .clk(clk),
    .reset(reset)
);

//---------------- CLOCK ----------------//
always #5 clk = ~clk;   // 10ns clock

//---------------- TEST ----------------//
initial begin
    $dumpfile("top_module.vcd");
    $dumpvars(0, top_module_tb);

    // Init
    clk = 0;
    reset = 1;
    ip_32 = 0;
    write_en = 1;

    #10;
    reset = 0;

    // -------- LOAD PROGRAM -------- //
// localparam MOV = 6'b000000;
// localparam ADD = 6'b000100;
// localparam MUL = 6'b000111;
// localparam STORE = 6'b000011;
// MOV R1,3

// FIX (applies to every instruction line below): the hold time after each ip_32 assignment was #20 (two clock edges)
// while write_en=1, so every instruction was written into two consecutive instruction-memory slots. It is now #10
// (one 10 ns clock period) so each instruction is stored exactly once.
// MOV R1, #5   → Format (a)   // FIX: comment said #2, the encoded immediate is 8'b00000101 = 5
ip_32 = {6'b000000, 5'b00001, 13'b0000000000000, 8'b00000101}; #10;

// MOV R2, #3   → Format (a)
ip_32 = {6'b000000, 5'b00010, 13'b0000000000000, 8'b00000011}; #10;


// a² = R1 * R1 → R3   → Format (e)
ip_32 = {6'b000111, 5'b00000, 5'b00011, 6'b000000, 5'b00001, 5'b00001}; #10;


// a³ = R3 * R1 → R4   → Format (e)
ip_32 = {6'b000111, 5'b00000, 5'b00100, 6'b000000, 5'b00011, 5'b00001}; #10;


// b² = R2 * R2 → R5   → Format (e)
ip_32 = {6'b000111, 5'b00000, 5'b00101, 6'b000000, 5'b00010, 5'b00010}; #10;


// b³ = R5 * R2 → R6   → Format (e)
ip_32 = {6'b000111, 5'b00000, 5'b00110, 6'b000000, 5'b00101, 5'b00010}; #10;


// result = R4 + R6 → R7   → Format (e)
ip_32 = {6'b000100, 5'b00000, 5'b00111, 6'b000000, 5'b00100, 5'b00110}; #10;


// STORE MEM[10], R7   → Format (d)
ip_32 = {6'b000011, 8'b00001010, 13'b0000000000000, 5'b00111}; #10;
    // -------- EXECUTION -------- //
    write_en = 0;

    #220;

    // -------- FINAL OUTPUT -------- //
    $display("====================================");
    $display("FINAL RESULT REGISTER R7 = %d", uut.rf.registers[7]); // FIX: label said R6 but the value printed is registers[7] (R7)
    $display("FINAL RESULT MEMORY[10]  = %d", uut.wb1.dm.memory[10]);
    $display("====================================");

    $finish; // FIX: was $stop, which pauses and waits for input in batch/command-line simulators; $finish ends the run
end

//---------------- MONITOR ----------------//
initial begin
    $monitor("TIME=%0t | INSTR=%b | REG1=%d | REG2=%d | ALU_OUT=%d",
        $time,
        uut.instr_out,
        uut.write_data1,
        uut.write_data2,
        uut.alu_out
    );
    
end

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2025 01:27:07 PM
// Design Name: 
// Module Name: control_unit_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module control_unit_tb;
    reg clk;
    reg rst;
    reg valid;
    reg [31:0] instruction;
    wire ready;
    wire error;

    initial clk = 0;
    always #5 clk = ~clk;
    
    control_unit #(.WIDTH(32), .NUM_REGS(16)) dut (
        .clk(clk),
        .rst(rst),
        .instruction(instruction),
        .valid(valid),
        .ready(ready),
        .error(error)
    );

    wire [31:0] r0, r1, r2, r3, r4, r5, r6, r7;
    wire [31:0] r8, r9, r10, r11, r12, r13, r14, r15;
    assign r0  = dut.myRegister.the_regs[0];
    assign r1  = dut.myRegister.the_regs[1];
    assign r2  = dut.myRegister.the_regs[2];
    assign r3  = dut.myRegister.the_regs[3];
    assign r4  = dut.myRegister.the_regs[4];
    assign r5  = dut.myRegister.the_regs[5];
    assign r6  = dut.myRegister.the_regs[6];
    assign r7  = dut.myRegister.the_regs[7];
    assign r8  = dut.myRegister.the_regs[8];
    assign r9  = dut.myRegister.the_regs[9];
    assign r10 = dut.myRegister.the_regs[10];
    assign r11 = dut.myRegister.the_regs[11];
    assign r12 = dut.myRegister.the_regs[12];
    assign r13 = dut.myRegister.the_regs[13];
    assign r14 = dut.myRegister.the_regs[14];
    assign r15 = dut.myRegister.the_regs[15];

    // Test sequence
    initial begin
        rst = 1; valid = 0; instruction = 0; #20;
        
        
        rst = 0; #10;

        // Test ADD: R0 = R1 + R2
        instruction = 32'b00000000000000_0011_0010_0001_000000; 
        valid = 1;
        #10;
        valid = 0;
        #10;

        // Test ADDI: R3 = R4 + 5
        instruction = 32'b000000000000000101_0100_0011_101000;
        valid = 1;
        #10;
        valid = 0;
        #10;

        // Test invalid opcode
        instruction = 32'hFFFFFFFF; 
        valid = 1;
        #10;
        valid = 0;
        #10;

        $stop;
    end


endmodule

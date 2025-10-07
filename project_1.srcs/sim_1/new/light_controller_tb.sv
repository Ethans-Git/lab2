`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/03/2025 02:46:18 PM
// Design Name: 
// Module Name: light_controller_tb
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


module light_controller_tb(
    );
    reg clk;
    reg rst;
    reg button;
    wire[2:0] light_state1;
    wire[2:0] light_state2;
    wire[2:0] light_state3;
    
    // Reset clock 
    initial clk = 0;
    always #5 clk = ~clk;
    
    initial begin
        rst = 1; button = 0; #10; rst = 0;
        
        button = 1; #10;
        button = 0; #10;
        button = 1; #100;
        button = 0; #100;
        button = 1; #1000;
        button = 0; #1000;
        button = 1; #2000;
        button = 0; #2000;
        $stop;
    end
    
    light_controller #(.clockCycles(1)) light1Cycle (.clk, .rst, .button, .light_state(light_state1));
    light_controller #(.clockCycles(10)) light2Cycle (.clk, .rst, .button, .light_state(light_state2));
    light_controller #(.clockCycles(20)) light3Cycle (.clk, .rst, .button, .light_state(light_state3));
    
    
endmodule

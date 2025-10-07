`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/26/2025 02:42:12 PM
// Design Name: 
// Module Name: light_controller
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


module light_controller #(parameter clockCycles)(
    input wire clk,
    input wire rst,
    input wire button,
    output wire [2:0] light_state
    );
    reg [2:0] light_state_reg;
    reg [$clog2(clockCycles)-1:0] cyclesLeft;
    assign light_state = light_state_reg;
    
    always @ (posedge clk) begin
        if (rst) begin
            light_state_reg <= 3'd0;
            cyclesLeft <= clockCycles - 1;
        end else begin
            if ((button) && (cyclesLeft > 0)) 
                cyclesLeft <= cyclesLeft - 1;
            else if (button) begin
                light_state_reg <= light_state_reg + 1;
                cyclesLeft <= clockCycles - 1;
            end else begin
                light_state_reg <= 3'd0;
                cyclesLeft <= clockCycles - 1;
            end
        end
    end
endmodule

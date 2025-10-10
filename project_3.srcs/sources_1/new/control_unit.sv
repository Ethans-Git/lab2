`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2025 01:47:44 AM
// Design Name: 
// Module Name: control_unit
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


module control_unit #(parameter WIDTH = 32, parameter NUM_REGS = 16) (
    input wire clk,
    input wire rst,
    input wire [31:0] instruction,
    input wire valid,
    output wire ready,
    output wire error
    );
    // Register Connections
    reg  we;
    reg  [WIDTH-1:0] d_in;
    reg  [$clog2(NUM_REGS)-1:0] rd_sel, rs_sel, rt_sel;
    wire [WIDTH-1:0] rs, rt;
    
    // ALU Connections
    reg  [5:0] alu_control;
    reg [WIDTH-1:0] alu_op1;
    reg [WIDTH-1:0] alu_op2;
    wire [WIDTH-1:0] alu_res;
    wire alu_error;
    
    // For output (in a single-cycle processor, ready is always 1)
    assign ready = 1'b1;
    reg is_error;
    assign error = is_error;    
    
    register_file #(.DATA_WIDTH(WIDTH), .NUM_REGS(NUM_REGS)) myRegister (
        .clk(clk),
        .we(we),
        .d_in(d_in),
        .rd_sel(rd_sel),
        .rs_sel(rs_sel),
        .rt_sel(rt_sel),
        .rs(rs),
        .rt(rt)
     );
    
    alu #(.OPWIDTH(WIDTH)) myALU (
        .op1(alu_op1),
        .op2(alu_op2),
        .control(alu_control),
        .res(alu_res),
        .error(alu_error)
    );
    
    // Instruction Fetch
    wire [5:0]  opcode = instruction[5:0];
    wire [3:0]  op1 = instruction[9:6];
    wire [3:0]  op2 = instruction[13:10];
    wire [3:0]  op3 = instruction[17:14];
    wire [17:0] immediate = instruction[31:14];
    
    // Type A Instructions
    localparam AND = 6'b000000;
    localparam OR = 6'b000001;
    localparam XOR = 6'b000010;
    localparam XNOR =  6'b000011;
    localparam SLL = 6'b000100;
    localparam SRL = 6'b000101;
    localparam SLA = 6'b000110;
    localparam SRA = 6'b000111;
    localparam ADD = 6'b001000;
    localparam SUB = 6'b001001;
    localparam LT = 6'b001010;
    localparam EQ = 6'b001011;
    localparam GR = 6'b001100;
    
    // Type B Instructions
    localparam ANDI = 6'b100000;
    localparam ORI = 6'b100001;
    localparam XORI = 6'b100010;
    localparam XNORI =  6'b100011;
    localparam SLLI = 6'b100100;
    localparam SRLI = 6'b100101;
    localparam SLAI = 6'b100110;
    localparam SRAI = 6'b100111;
    localparam ADDI = 6'b101000;
    localparam SUBI = 6'b101001;
    localparam LTI = 6'b101010;
    localparam EQI = 6'b101011;
    localparam GRI = 6'b101100;
    
    always @ (posedge clk) begin
        if (rst) begin
            we <= 0;
            d_in <= 0;
            rd_sel <= 0;
            rs_sel <= 0;
            rt_sel <= 0;
            alu_op1 <= 0;
            alu_op2 <= 0;
            alu_control <= 0;
            is_error <= 0;
        end else begin     
            // Default
            we <= 0;
            is_error <= 0;     
            if (valid) begin
                // INSTRUCTION FETCH
                if (opcode <= 12) begin
                    rs_sel <= op2;
                    rt_sel <= op3;
                    alu_op1 <= rs;
                    alu_op2 <= rt;
                    rd_sel <= op1;
                    we <= 1;
                    case (opcode)
                        AND: alu_control <= 6'b000010;
                        OR: alu_control <= 6'b000011;
                        XOR: alu_control <= 6'b000001;
                        XNOR: alu_control <= 6'b000100;
                        SLL: alu_control <= 6'b000101;
                        SRL: alu_control <= 6'b000110;
                        SLA: alu_control <= 6'b000111;
                        SRA: alu_control <= 6'b001000;
                        ADD: alu_control <= 6'b001001;
                        SUB: alu_control <= 6'b001010;
                        LT: alu_control <= 6'b001011;
                        EQ: alu_control <= 6'b001100;
                        GR: alu_control <= 6'b001101;
                        default: alu_control <= 6'b000000;
                    endcase
                    d_in <= alu_res;
                end else if (opcode >= 32 && opcode <= 44) begin
                    rs_sel <= op2;
                    alu_op1 <= rs;
                    alu_op2 <= immediate;
                    rd_sel <= op1;
                    we <= 1;
                    case (opcode)
                        ANDI: alu_control <= 6'b000010;
                        ORI: alu_control <= 6'b000011;
                        XORI: alu_control <= 6'b000001;
                        XNORI: alu_control <= 6'b000100;
                        SLLI: alu_control <= 6'b000101;
                        SRLI: alu_control <= 6'b000110;
                        SLAI: alu_control <= 6'b000111;
                        SRAI: alu_control <= 6'b001000;
                        ADDI: alu_control <= 6'b001001;
                        SUBI: alu_control <= 6'b001010;
                        LTI: alu_control <= 6'b001011;
                        EQI: alu_control <= 6'b001100;
                        GRI: alu_control <= 6'b001101;
                        default: alu_control <= 6'b000000;
                    endcase
                    d_in = alu_res;
                end else begin 
                    is_error <= 1;
                end;    
            end
        end
    end
endmodule

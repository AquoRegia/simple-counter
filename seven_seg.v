`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:15:22 01/28/2026 
// Design Name: 
// Module Name:    seven_seg 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module seven_seg(
    input wire [1:0] an_num,
    input wire [3:0] csec_ones, sec_ones, csec_tens, sec_tens,
    output reg [6:0] seg,
    output reg [3:0] an,
    output reg dp
    );

    reg [6:0] num1, num2, num3, num4;
    
    always @(*) begin
    case (csec_ones)
        4'd0: num4 = 7'b1000000;
        4'd1: num4 = 7'b1111001;
        4'd2: num4 = 7'b0100100;
        4'd3: num4 = 7'b0110000;
        4'd4: num4 = 7'b0011001;
        4'd5: num4 = 7'b0010010;
        4'd6: num4 = 7'b0000010;
        4'd7: num4 = 7'b1111000;
        4'd8: num4 = 7'b0000000;
        4'd9: num4 = 7'b0010000;
        default: num4 = 7'b1111111; // blank / all off
    endcase
        case (csec_tens)
        4'd0: num3 = 7'b1000000;
        4'd1: num3 = 7'b1111001;
        4'd2: num3 = 7'b0100100;
        4'd3: num3 = 7'b0110000;
        4'd4: num3 = 7'b0011001;
        4'd5: num3 = 7'b0010010;
        4'd6: num3 = 7'b0000010;
        4'd7: num3 = 7'b1111000;
        4'd8: num3 = 7'b0000000;
        4'd9: num3 = 7'b0010000;
        default: num3 = 7'b1111111; // blank / all off
    endcase
        case (sec_ones)
        4'd0: num2 = 7'b1000000;
        4'd1: num2 = 7'b1111001;
        4'd2: num2 = 7'b0100100;
        4'd3: num2 = 7'b0110000;
        4'd4: num2 = 7'b0011001;
        4'd5: num2 = 7'b0010010;
        4'd6: num2 = 7'b0000010;
        4'd7: num2 = 7'b1111000;
        4'd8: num2 = 7'b0000000;
        4'd9: num2 = 7'b0010000;
        default: num2 = 7'b1111111; // blank / all off
    endcase
        case (sec_tens)
        4'd0: num1 = 7'b1000000;
        4'd1: num1 = 7'b1111001;
        4'd2: num1 = 7'b0100100;
        4'd3: num1 = 7'b0110000;
        4'd4: num1 = 7'b0011001;
        4'd5: num1 = 7'b0010010;
        default: num1 = 7'b1111111; // blank / all off
    endcase
    end

        always @(*) begin
        dp  = 1'b0;
        case (an_num)
            2'b00 : begin 
                an <=  4'b0111;
                seg <= num1;
            end
            2'b01 : begin
                an <=  4'b1011;
                seg <= num2;
            end
            2'b10 : begin 
                an <=  4'b1101;
                seg <= num3;
            end
            2'b11 : begin
                an <=  4'b1110;
                seg <= num4;
            end
        endcase
    end

endmodule

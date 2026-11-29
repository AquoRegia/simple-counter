`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: PATATES PRES
// 
// Create Date:    02:16:09 01/28/2026 
// Design Name: 
// Module Name:    counter 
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
module counter(
    input wire [1:0] btn,
    input wire clk,
    output wire [6:0] seg,
    output wire dp,
    output wire [3:0] an
    );

    reg [31:0] divider = 32'b0;

    reg [15:0] disp_counter = 16'b0;
    reg [1:0] an_num;

    reg [3:0] csec_ones = 4'd0;
    reg [3:0] csec_tens = 4'd0;
    reg [3:0] sec_ones  = 4'd0;
    reg [3:0] sec_tens  = 4'd0;

    wire reset_state;
    reg reset, reset_prev;
    wire pause;

    initial begin
        reset <= 1'b0;
        reset_prev <= 1'b0;
    end

    toggler pause_toggle (
        .but_p(btn[0]),
        .clk(clk),
        .toggle(pause)
    );

     toggler reset_toggle (
        .but_p(btn[1]),
        .clk(clk),
        .toggle(reset_state)
    );

    always @(posedge clk) begin
        reset <= reset_state;
        reset_prev <= reset;
        if (reset != reset_prev) begin
            csec_ones <= 4'd0;
            csec_tens <= 4'd0;
            sec_ones <= 4'd0;
            sec_tens <= 4'd0;
        end
            if (!pause) begin
                 if (divider == 32'd499999) begin
                divider <= 32'd0;

                // increment centiseconds
                if (csec_ones == 4'd9) begin
                    csec_ones <= 4'd0;

                    if (csec_tens == 4'd9) begin
                        csec_tens <= 4'd0;

                        // increment seconds
                        if (sec_ones == 4'd9) begin
                            sec_ones <= 4'd0;

                            if (sec_tens == 4'd5)
                                sec_tens <= 4'd0;
                            else
                                sec_tens <= sec_tens + 4'd1;

                        end 
                        else begin
                            sec_ones <= sec_ones + 4'd1;
                        end

                    end else begin
                        csec_tens <= csec_tens + 4'd1;
                    end

                end else begin
                    csec_ones <= csec_ones + 4'd1;
                end

            end else begin
                divider <= divider + 32'd1;
            end
            end
   
    end


    always @(posedge clk) begin
            if (disp_counter == 16'd12500) begin
                disp_counter <= 16'b0;
				if (an_num == 2'b11) begin 
                    an_num <= 2'b0;
                end
				else an_num <= an_num + 1'b1;
            end
        else disp_counter <= disp_counter + 1'b1;
    end

    seven_seg segment_cont (
        .an_num(an_num),
        .csec_ones(csec_ones),
        .csec_tens(csec_tens),
        .sec_ones(sec_ones),
        .sec_tens(sec_tens),
        .seg(seg),
        .an(an),
        .dp(dp)
    );


endmodule

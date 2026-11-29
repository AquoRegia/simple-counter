`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:10:02 02/12/2026 
// Design Name: 
// Module Name:    toggler 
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
module toggler #(
    parameter integer THRESH = 50000
)(
    input  wire but_p,
    input  wire clk,
    output reg toggle
);

reg s1, s2;
reg [15:0] cnt;
reg armed;  // 1 = ready to accept a new press

initial begin
    toggle = 1'b0;
    cnt    = 0;
    armed  = 1'b1;
    s1     = 1'b0;
    s2     = 1'b0;
end

always @(posedge clk) begin
    // 2-FF synchronizer
    s1 <= but_p;
    s2 <= s1;

    if (s2 == 1'b0) begin
        // released -> re-arm and clear counter
        cnt   <= 0;
        armed <= 1'b1;
    end else begin
        // pressed
        if (armed) begin
            if (cnt == THRESH-1) begin
                toggle <= ~toggle;   // one toggle per press
                armed  <= 1'b0;      // disarm until release
                cnt    <= 0;
            end else begin
                cnt <= cnt + 1'b1;
            end
        end
    end
end

endmodule
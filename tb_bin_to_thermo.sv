`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 12:09:16
// Design Name: 
// Module Name: tb_bin_to_thermo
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


module tb_bin_to_thermo;

    parameter bin_width    = 3;
    parameter thermo_width = 2**bin_width;

    logic [bin_width-1:0]    bin_in;
    logic [thermo_width-1:0] thermo_out;

    bin_to_thermo #(
        .bin_width(bin_width)
    ) dut (
        .bin_in(bin_in),
        .thermo_out(thermo_out)
    );

    initial begin
        bin_in = 0;
        #10;

        for (int i = 0; i < thermo_width; i++) begin
            bin_in = i;
            #10;
        end

        bin_in = thermo_width - 1;
        #10;

        $finish;
    end

endmodule


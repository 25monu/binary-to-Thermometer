`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 12:08:15
// Design Name: 
// Module Name: bin_to_thermo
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

//This a binary to thermometer decoder 

module bin_to_thermo #(

parameter bin_width = 3,
parameter thermo_width = 2**bin_width
)(

input logic  [bin_width -1:0] bin_in,
output logic [thermo_width -1:0] thermo_out 
    );
    
always_comb begin
         thermo_out = 3'd0;
 for (int i = 0; i < thermo_width ; i++)begin
          if( i < bin_in) 
             thermo_out [i] = 1'b1;
 end 
end
endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.07.2026 15:06:44
// Design Name: 
// Module Name: mod_uni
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


module mod_uni(
input clk,rst,ena,
input [1:0]mode,
output reg[1:0]count_3,
output reg[2:0]count_5,
output reg[2:0]count_7,
output reg[3:0]count_15 );
 //reg [3:0]count;
    
    always @(posedge clk)
    begin
    if(rst) begin
    count_3<=2'd2;
    count_5<=3'd4;
    count_7<=3'd6;
    count_15<=4'd14;
    end
    
    
    else
    if(ena)
    begin
   
    case(mode)
    2'b00:begin
    if(count_3 ==2'd0)
    
    count_3<=2'd2;
    else
    count_3<=count_3-1;
    end
 
     2'b01:begin
    if(count_5 == 3'd0)
    count_5<=3'd4;
    else
    count_5<=count_5-1;
    end
     2'b10:begin
    if(count_7 ==3'd0)
    count_7<=3'd6;
    else
    count_7<=count_7-1;
    end
     2'b11:begin
    if(count_15 == 4'd0)
    count_15<=4'd14;
    else
    count_15<=count_15-1;
    end
    default:begin 
    count_3<=2'd2;
    count_5<=3'd4;
    count_7<=3'd7;
    count_15<=4'd14;
    end
    endcase

    
    end
    
   end  
endmodule

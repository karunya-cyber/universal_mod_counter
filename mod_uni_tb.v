`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.07.2026 15:19:10
// Design Name: 
// Module Name: mod_uni_tb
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


module mod_uni_tb(

    );
    reg clk,rst,ena;
    reg [1:0]mode;
     wire[1:0]count_3;
      wire [2:0]count_5;
     wire[2:0]count_7;
    wire [3:0]count_15;
    
    mod_uni dut(clk,rst,ena,mode,count_3,count_5,count_7,count_15);
   
    always #5 clk=~clk;
    
    initial 
    begin
    clk=1'b0;
    rst=1'b1;
    ena=1'b0;
    mode=2'b00;
    #20;
    rst=1'b0;
    ena=1'b1;
    mode=2'b00;
    repeat(10) @(posedge clk);
    mode=2'b01;
    repeat(10) @(posedge clk);
    mode=2'b10;
    repeat(20) @(posedge clk);
    mode=2'b11;
    repeat(20) @(posedge clk);
    ena=1'b0;
    repeat(5) @(posedge clk);
    $finish;
    
    
    
    
   
      
end
    

    
endmodule

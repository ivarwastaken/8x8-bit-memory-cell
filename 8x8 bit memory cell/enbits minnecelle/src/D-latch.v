//-----------------------------------------------------------------------------
//
// Title       : \D-latch\ 
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/D-latch.v
// Generated   : Fri Nov 15 13:26:38 2024
// From        : Interface description file
// By          : ItfToHdl ver. 1.0
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//-----------------------------------------------------------------------------

`timescale 1ps / 1ps

//{{ Section below this comment is automatically maintained
//    and may be overwritten
//{module {\D-latch\ }}

module \D-latch\  ( Inn ,clk ,Out ); 
	

input Inn;
wire Inn;
input clk;
wire clk;
output reg Out;
  


    always @(posedge clk or negedge clk) begin
        Out <= Inn;  
    end
	
/*
wire nInn, nOut, nenable, r, s;

not (nInn, Inn);                 

nand (r, Inn, enable);      
nand (s, nInn, enable);    
nand (Out, r, nOut);      
nand (nOut, s, Out);      
*/

// Enter your statements here //

endmodule

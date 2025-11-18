//-----------------------------------------------------------------------------
//
// Title       : \8-bit_work_memory_cell\ 
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/8-bit work memory cell.v
// Generated   : Fri Nov 15 11:41:40 2024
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
//{module {\8-bit_work_memory_cell\ }}

module \8-bit_work_memory_cell\  ( rw ,sel ,Input ,Output );

input rw;
wire rw;
input sel;
wire sel;
input [0:7] Input;
wire [0:7] Input;
output [0:7] Output;
wire [0:7] Output;

\enbits_minnecelle\ u1(Input[0] ,rw ,sel , Output[0]);	
\enbits_minnecelle\ u2(Input[1] ,rw ,sel , Output[1]);	
\enbits_minnecelle\ u3(Input[2] ,rw ,sel , Output[2]);	
\enbits_minnecelle\ u4(Input[3] ,rw ,sel , Output[3]);	
\enbits_minnecelle\ u5(Input[4] ,rw ,sel , Output[4]);	
\enbits_minnecelle\ u6(Input[5] ,rw ,sel , Output[5]);	
\enbits_minnecelle\ u7(Input[6] ,rw ,sel , Output[6]);	
\enbits_minnecelle\ u8(Input[7] ,rw ,sel , Output[7]);	   
										
//}} End of automatically maintained section

// Enter your statements here //

endmodule

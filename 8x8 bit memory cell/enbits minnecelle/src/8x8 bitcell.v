//-----------------------------------------------------------------------------
//
// Title       : \8x8_bitcell\ 
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/8x8 bitcell.v
// Generated   : Fri Nov 15 15:02:17 2024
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
//{module {\8x8_bitcell\ }}	  

module \8x8_bitcell\  ( select ,op ,clk, reset ,Input ,Adr3 ,Output, Out0);

input select;
wire select;
input op;
wire op;
input clk;
wire clk;	 
input reset;
wire reset;
input [0:7] Input;
wire [0:7] Input;
input [0:2] Adr3;
wire [0:2] Adr3;
output [0:7] Output;
wire [0:7] Output; 	 
wire valid, rw;
wire [0:7] Adr8;
wire [0:7] sel;
output [0:7] Out0;
wire [0:7] Out0;
wire [0:7] Out1;
wire [0:7] Out2;
wire [0:7] Out3;
wire [0:7] Out4;
wire [0:7] Out5;
wire [0:7] Out6;
wire [0:7] Out7;


FSM u1(op ,select ,clk, reset ,valid ,rw );	

Dekoder u2( Adr3[0] ,Adr3[1] ,Adr3[2] , Adr8 );	 

and (sel[0], valid, Adr8[0] );	  
and (sel[1], valid, Adr8[1] );
and (sel[2], valid, Adr8[2] );
and (sel[3], valid, Adr8[3] );
and (sel[4], valid, Adr8[4] );
and (sel[5], valid, Adr8[5] );
and (sel[6], valid, Adr8[6] );
and (sel[7], valid, Adr8[7] );	 

\8-bit_work_memory_cell\  u3( rw ,sel[0] ,Input ,Out0 );
\8-bit_work_memory_cell\  u4( rw ,sel[1] ,Input ,Out1 );
\8-bit_work_memory_cell\  u5( rw ,sel[2] ,Input ,Out2 );
\8-bit_work_memory_cell\  u6( rw ,sel[3] ,Input ,Out3 );
\8-bit_work_memory_cell\  u7( rw ,sel[4] ,Input ,Out4 ); 
\8-bit_work_memory_cell\  u8( rw ,sel[5] ,Input ,Out5 );
\8-bit_work_memory_cell\  u9( rw ,sel[6] ,Input ,Out6 );
\8-bit_work_memory_cell\ u10( rw ,sel[7] ,Input ,Out7 );	   


Outputmod u11( Out0 ,Out1 ,Out2 ,Out3 ,Out4 ,Out5 ,Out6 ,Out7 ,Output );





//}} End of automatically maintained section

// Enter your statements here //

endmodule	   



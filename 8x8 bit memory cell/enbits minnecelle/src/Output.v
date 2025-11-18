//-----------------------------------------------------------------------------
//
// Title       : Output
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/Output.v
// Generated   : Sat Nov 16 23:35:36 2024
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
//{module {Output}}

module Outputmod ( Inn0 ,Inn1 ,Inn2 ,Inn3 ,Inn4 ,Inn5 ,Inn6 ,Inn7 ,Output );
	
input [0:7] Inn0;
wire [0:7] Inn0;
input [0:7] Inn1;
wire [0:7] Inn1;
input [0:7] Inn2;
wire [0:7] Inn2;
input [0:7] Inn3;
wire [0:7] Inn3;
input [0:7] Inn4;
wire [0:7] Inn4;
input [0:7] Inn5;
wire [0:7] Inn5;
input [0:7] Inn6;
wire [0:7] Inn6;
input [0:7] Inn7;
wire [0:7] Inn7;

output [0:7] Output;
wire [0:7] Output;		

wire out01, out02, out11, out12, out21, out22, out31, out32, out41, out42, out51, out52, out61, out62, out71, out72;

or4 u11(Inn0[0], Inn1[0], Inn2[0], Inn3[0], out01);	  
or4 u12(Inn4[0], Inn5[0], Inn6[0], Inn7[0], out02);	
or (Output[0], out01, out02);


or4 u13(Inn0[1], Inn1[1], Inn2[1], Inn3[1], out11);
or4 u14(Inn4[1], Inn5[1], Inn6[1], Inn7[1], out12);	
or (Output[1], out11, out12);

or4 u15(Inn0[2], Inn1[2], Inn2[2], Inn3[2], out21);
or4 u16(Inn4[2], Inn5[2], Inn6[2], Inn7[2], out22);	
or (Output[2], out21, out22);

or4 u17(Inn0[3], Inn1[3], Inn2[3], Inn3[3], out31);
or4 u18(Inn4[3], Inn5[3], Inn6[3], Inn7[3], out32);	
or (Output[3], out31, out32);

or4 u19(Inn0[4], Inn1[4], Inn2[4], Inn3[4], out41);
or4 u20(Inn4[4], Inn5[4], Inn6[4], Inn7[4], out42);	
or (Output[4], out41, out42);

or4 u21(Inn0[5], Inn1[5], Inn2[5], Inn3[5], out51);
or4 u22(Inn4[5], Inn5[5], Inn6[5], Inn7[5], out52);	
or (Output[5], out51, out52);

or4 u23(Inn0[6], Inn1[6], Inn2[6], Inn3[6], out61);
or4 u24(Inn4[6], Inn5[6], Inn6[6], Inn7[6], out62);	
or (Output[6], out61, out62);

or4 u25(Inn0[7], Inn1[7], Inn2[7], Inn3[7], out71);
or4 u26(Inn4[7], Inn5[7], Inn6[7], Inn7[7], out72);	
or (Output[7], out71, out72);

//}} End of automatically maintained section

// Enter your statements here //

endmodule

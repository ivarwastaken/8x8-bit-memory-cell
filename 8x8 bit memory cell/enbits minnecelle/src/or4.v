//-----------------------------------------------------------------------------
//
// Title       : or4
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/or4.v
// Generated   : Fri Nov 15 16:17:35 2024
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
//{module {or4}}



module or4 (in0, in1, in2, in3, Out);		 
input in0, in1, in2, in3;
output Out;
wire Out;	 

wire in01, in23;

or (in01, in0, in1);
or (in23, in2, in3); 
or (Out, in01, in23);




endmodule



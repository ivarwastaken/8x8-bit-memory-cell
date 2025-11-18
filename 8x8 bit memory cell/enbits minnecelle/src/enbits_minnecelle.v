//-----------------------------------------------------------------------------
//
// Title       : \enbits_minnecelle\ 
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/enbits minnecelle.v
// Generated   : Thu Oct 24 00:34:25 2024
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
//{module {\enbits_minnecelle\ }}

module \enbits_minnecelle\  ( Inn ,op ,sel ,Out);

input Inn;
wire Inn;
input op;
wire op;
input sel;
wire sel;
output Out;
wire Out; 
wire mout;  
wire mout2;

wire nInn;
wire go;
wire wr;   
wire nrw;
wire nop;
wire take;


//}} End of automatically maintained section	
not (nInn, Inn);
and (go, op, sel);
and (wr, go, Inn);	 
and (nwr, go, nInn);
nor (mout, mout2, nwr);
nor (mout2, mout, wr);
not (nop, op);
and (take, nop, sel);
and (Out, mout, take);

// Enter your statements here //

endmodule

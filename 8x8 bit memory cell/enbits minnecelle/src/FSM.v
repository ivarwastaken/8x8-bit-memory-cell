//-----------------------------------------------------------------------------
//
// Title       : FSM
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/FSM.v
// Generated   : Fri Nov 15 12:36:04 2024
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
//{module {FSM}}

module FSM ( op ,sel ,clk, reset ,valid ,rw );

input op;
wire op;
input sel;
wire sel;
input clk;
wire clk; 
input reset;
wire reset;
output valid;
wire valid;
output rw;
wire rw;	


wire rerw, revalid;


wire write, nwrite, dvalid, drw;

\D-latch\ u1 (rw ,clk ,drw);  
\D-latch\ u2 (valid ,clk ,dvalid); 	  

nand (nwrite, drw, dvalid);
not (write, nwrite);

or (rerw, op, write);
and (revalid, sel, nwrite);	


or (rw, reset, rerw);
or (valid, reset, revalid);


//}} End of automatically maintained section

// Enter your statements here //   

/*
\D-latch\ u1 (rw ,clk ,drw);  
\D-latch\ u2 (valid ,clk ,dvalid); 	  

//behind dlatch
nand (nwrite, drw, dvalid);
not (write, nwrite);

//logic with state
nor (rerw, op, write);
nand (revalid, sel, nwrite);	

//logic with reset
nor (rw, reset, rerw);
nor (valid, reset, revalid);

*/
//}} End of automatically maintained section

// Enter your statements here //

endmodule

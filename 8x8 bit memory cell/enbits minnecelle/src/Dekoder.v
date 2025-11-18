//-----------------------------------------------------------------------------
//
// Title       : Dekoder
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/Dekoder.v
// Generated   : Fri Nov 15 11:54:33 2024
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
//{module {Dekoder}}

module Dekoder ( adr0 ,adr1 ,adr2 ,Adr );

input adr0;
wire adr0;
input adr1;
wire adr1;
input adr2;
wire adr2;
output [0:7] Adr;
wire [0:7] Adr;	

wire Nadr0;
wire Nadr1;
wire Nadr2;

wire adr01;
wire adr11;
wire adr21;	
wire adr31;
wire adr41;
wire adr51;
wire adr61;
wire adr71;

not (Nadr0, adr0);
not (Nadr1, adr1);
not (Nadr2, adr2);

and (adr01, Nadr0, Nadr1);  
and (adr11, adr0, Nadr1);
and (adr21, Nadr0, adr1);
and (adr31, adr0, adr1);
and (adr41, Nadr0, Nadr1);
and (adr51, adr0, Nadr1);
and (adr61, Nadr0, adr1);
and (adr71, adr0, adr1);	 

and (Adr[0], adr01, Nadr2); 
and (Adr[1], adr11, Nadr2);
and (Adr[2], adr21, Nadr2);
and (Adr[3], adr31, Nadr2);
and (Adr[4], adr41, adr2);
and (Adr[5], adr51, adr2);
and (Adr[6], adr61, adr2);
and (Adr[7], adr71, adr2);


//}} End of automatically maintained section

// Enter your statements here //

endmodule

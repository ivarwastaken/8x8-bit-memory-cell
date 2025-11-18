//-----------------------------------------------------------------------------
//
// Title       : testbench
// Design      : enbits minnecelle
// Author      : ivar@holsvik.com
// Company     : NTNU
//
//-----------------------------------------------------------------------------
//
// File        : c:/Aldec/My_designs/Ic_prosjekt/enbits minnecelle/src/testbench.v
// Generated   : Thu Oct 24 00:59:03 2024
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
//{module {testbench}}

module testbench;
  	/*
	
	reg Inn, op, sel;          
	wire Out;            
	
	
    \enbits_minnecelle\ uut (   
	.Inn(Inn),
	.op(op),
	.sel(sel),
	.Out(Out)
    );
  
 
	initial begin
	  $monitor("Time: %0t | Inn: %b, sel: %b, op: %b -> Out: %b", $time, Inn, op, sel, Out);
	  
	  for (int i = 0; i < 8; i = i + 1) begin
	    {Inn, op, sel} = i;  
	    #10000;
	  end
	  
	  $finish;
	end
	

// Fsm testbench

	reg op, sel, clk, reset;	 
	wire rw, valid;

	FSM uut (
	.op(op),
	.sel(sel),
	.clk(clk),
	.reset(reset),
	.valid(valid),
	.rw(rw)
	);
	
	initial begin 
	
		for (int i = 12; i > 0; i = i - 1) begin
	    	{reset, sel, op, clk} = i;  // Assign different binary values to sel, op, clk
	    	#10000; 
			
		end
	
		op = 1;
		sel = 1;
		for (int i = 12; i > 0; i = i - 1)begin
			 #10000 clk = i %2;
		   
		
  
		end
		$finish;
	end
	
	
	
	//dekoder testbench
	
	reg Adr0, Adr1, Adr2;
	wire [0:7] Adr;
	
	Dekoder uut (
	.adr0(Adr0),
	.adr1(Adr1),
	.adr2(Adr2),
	.Adr(Adr)
	);
	
	initial begin
	  $monitor("Time: %0t | Adr0: %b, Adr1: %b, Adr2: %b -> Adr[0]: %b,%b,%b,%b,%b,%b,%b,%b", $time, Adr0, Adr1, Adr2, Adr[0], Adr[1], Adr[2], Adr[3], Adr[4], Adr[5], Adr[6], Adr[7]);
	  
	  // Test all possible input combinations automatically
	  for (int i = 8; i > 0; i = i - 1) begin
	    {Adr2, Adr1, Adr0} = i;  // Assign different binary values to a and b
	    #10000;
	  end
	  
	  $finish;
	end		 
	
 	
	
	// bench 8bit
	
	reg rw, sel;
	reg [0:7] Input;
	wire [0:7] Output;
	
	
	\8-bit_work_memory_cell\ uut ( 
	.rw(rw),
	.sel(sel),
	.Input(Input),
	.Output(Output)
	);
	
	initial begin
		
		$monitor("Time: %0t | Input: %b,%b,%b,%b,%b,%b,%b,%b, sel: %b, rw: %b -> Output: %b,%b,%b,%b,%b,%b,%b,%b, ", $time, Input[0],Input[1],Input[2],Input[3],Input[4],Input[5],Input[6],Input[7], rw, sel, Output[0], Output[1], Output[2], Output[3], Output[4], Output[5], Output[6], Output[7]);
		
		#100 Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 0; Input[4] = 1; Input[5] = 0; Input[6] = 0; Input[7] = 1; rw = 1; sel = 1;
		#100
		rw = 0;
		sel = 1;
		#100
	$finish;
	end	   
	
	
	
	
	
	
	//Output
	
	
	reg [0:7] Inn1;		  
	reg [0:7] Inn2;
	reg [0:7] Inn3;
	reg [0:7] Inn4;
	reg [0:7] Inn5;
	reg [0:7] Inn6;
	reg [0:7] Inn7;
	reg [0:7] Inn0;
	
	wire [0:7] Output;
	
	
	Output uut ( 
	.Inn0(Inn0),
	.Inn1(Inn1),
	.Inn2(Inn2),
	.Inn3(Inn3),
	.Inn4(Inn4),
	.Inn5(Inn5),
	.Inn6(Inn6),
	.Inn7(Inn7),
	.Output(Output)
	);
	
	initial begin
		
		$monitor("Time: %0t |  Inn0: %b,%b,%b,%b,%b,%b,%b,%b,, Inn1: %b,%b,%b,%b,%b,%b,%b,%b,  Inn2: %b,%b,%b,%b,%b,%b,%b,%b,  Inn3: %b,%b,%b,%b,%b,%b,%b,%b, Inn4: %b,%b,%b,%b,%b,%b,%b,%b,  Inn5: %b,%b,%b,%b,%b,%b,%b,%b,  Inn6: %b,%b,%b,%b,%b,%b,%b,%b,  Inn7: %b,%b,%b,%b,%b,%b,%b,%b -> Output: %b,%b,%b,%b,%b,%b,%b,%b, ", $time, Inn0[0],Inn0[1],Inn0[2],Inn0[3],Inn0[4],Inn0[5],Inn0[6],Inn0[7], Inn1[0],Inn1[1],Inn1[2],Inn1[3],Inn1[4],Inn1[5],Inn1[6],Inn1[7], Inn2[0],Inn2[1],Inn2[2],Inn2[3],Inn2[4],Inn2[5],Inn2[6],Inn2[7], Inn3[0],Inn3[1],Inn3[2],Inn3[3],Inn3[4],Inn3[5],Inn3[6],Inn3[7],Inn4[0],Inn4[1],Inn4[2],Inn4[3],Inn4[4],Inn4[5],Inn4[6],Inn4[7],Inn5[0],Inn5[1],Inn5[2],Inn5[3],Inn5[4],Inn5[5],Inn5[6],Inn5[7],Inn6[0],Inn6[1],Inn6[2],Inn6[3],Inn6[4],Inn6[5],Inn6[6],Inn6[7],Inn7[0],Inn7[1],Inn7[2],Inn7[3],Inn7[4],Inn7[5],Inn7[6],Inn7[7], Output[0], Output[1], Output[2], Output[3], Output[4], Output[5], Output[6], Output[7]); 	
		
		foreach (Inn7[i])
			Inn0[i] = 0; 
		foreach (Inn7[i])
			Inn1[i] = 0;  
		foreach (Inn7[i])
            Inn2[i] = 0;
		foreach (Inn7[i])
			Inn3[i] = 0;
		foreach (Inn7[i])
            Inn4[i] = 0;
		foreach (Inn7[i])
            Inn5[i] = 0;
		foreach (Inn7[i])
            Inn6[i] = 0;
		foreach (Inn7[i])
            Inn7[i] = 0;	
			
		for (int i = 1; i < 2**7 +1; i = i*2) begin
	    	{Inn7[7], Inn6[6], Inn5[5], Inn4[4], Inn3[3], Inn2[2], Inn1[1], Inn0[0]} = i;  // Assign different binary values to a and b
	    	#100;
		end
		$finish;
	end		

	*/
	//8x8bit testbench
	
	
	reg select, op, clk, reset;
	reg [0:7] Input;  
	reg [0:2] Adr3;
	wire [0:7] Output;	
	wire [0:7] Out0;
	
	
	\8x8_bitcell\  uut ( 
	.select(select),
	.op(op),
	.clk(clk), 
	.reset(reset),
	.Input(Input),
	.Adr3(Adr3),
	.Output(Output),   
	.Out0(Out0)
	);		
	
	initial begin
		
		$monitor("Time: %0t | select: %b, op: %b, clk: %b, reset: %b, Input: %b,%b,%b,%b,%b,%b,%b,%b, Adr3: %b,%b,%b -> Output: %b,%b,%b,%b,%b,%b,%b,%b, Out0: %b,%b,%b,%b,%b,%b,%b,%b  ", $time, select, op, clk, reset,  Input[0],Input[1],Input[2],Input[3],Input[4],Input[5],Input[6],Input[7], Adr3[0], Adr3[1], Adr3[2], Output[0], Output[1], Output[2], Output[3], Output[4], Output[5], Output[6], Output[7],  Out0[0], Out0[1], Out0[2], Out0[3], Out0[4], Out0[5], Out0[6], Out0[7]); 
		
		// test store and read names
		
		//reset Fsm
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 1;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 1;
	   	#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 1;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 1;
																					  
		//write ivar kris																																												   
		
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 0;   									
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 0; Input[4] = 1; Input[5] = 0; Input[6] = 0; Input[7] = 1; op = 1; select = 1; clk = 1; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 0; Input[4] = 1; Input[5] = 0; Input[6] = 0; Input[7] = 1; op = 1; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0;   
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 0; 
	   	#100 Adr3[0] = 1; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 1; Input[4] = 0; Input[5] = 1; Input[6] = 1; Input[7] = 0; op = 1; select = 1; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0; 
		#100 Adr3[0] = 0; Adr3[1] = 1; Adr3[2] = 0; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 1; op = 1; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 1; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0; 
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 0; 
		#100 Adr3[0] = 1; Adr3[1] = 1; Adr3[2] = 0; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 1; Input[4] = 0; Input[5] = 0; Input[6] = 1; Input[7] = 0; op = 1; select= 1; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 1; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0; 
							 																																								 
							 
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 1; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 0; Input[4] = 1; Input[5] = 0; Input[6] = 1; Input[7] = 1; op = 1; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 0; Adr3[2] = 1; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 1; Input[4] = 0; Input[5] = 0; Input[6] = 1; Input[7] = 0; op = 1; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 0; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 1; Adr3[2] = 1; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 0; Input[4] = 1; Input[5] = 0; Input[6] = 0; Input[7] = 1; op = 1; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 1; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 1; Adr3[2] = 1; Input[0] = 0; Input[1] = 1; Input[2] =	1; Input[3] = 1; Input[4] = 0; Input[5] = 0; Input[6] = 1; Input[7] = 1; op = 1; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 1; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 1; reset = 0; 
		#100 Adr3[0] = 1; Adr3[1] = 1; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 0; clk = 0; reset = 0;
		
		
	//output
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 0; reset = 0;  
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 0; reset = 0;
	   	#100 Adr3[0] = 0; Adr3[1] = 1; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 1; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 0; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 0; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 1; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 1; reset = 0;
		#100 Adr3[0] = 1; Adr3[1] = 1; Adr3[2] = 1; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 0; reset = 0;
																																															  
																																														
		//test overwrite fsm
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 1; Input[1] = 1; Input[2] =	1; Input[3] = 1; Input[4] = 1; Input[5] = 1; Input[6] = 1; Input[7] = 1; op= 1; select = 1; clk = 1; 
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 1; select = 1; clk = 0; 
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 1; reset = 0;
		#100 Adr3[0] = 0; Adr3[1] = 0; Adr3[2] = 0; Input[0] = 0; Input[1] = 0; Input[2] =	0; Input[3] = 0; Input[4] = 0; Input[5] = 0; Input[6] = 0; Input[7] = 0; op = 0; select = 1; clk = 1; reset = 0;
							 
							 
							 
		$finish;			 
	end
	/*
	*/
	
endmodule


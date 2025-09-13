/*
clocking cb @(posedge clk);
    input  #1ns data_in;   // sample sau 1ns t? posedge clk
    output #2ns data_out;  // drive sau 2ns t? posedge clk
endclocking
*/
interface arb_if(input bit clk);
	logic [1:0] grant,request;
	logic reset;
	clocking cb @(posedge clk);
		output request;
		input grant;
	endcloking 

modport TEST(clocking cb, output reset);
modport DUT (input request,reset, output grant);
endinterface
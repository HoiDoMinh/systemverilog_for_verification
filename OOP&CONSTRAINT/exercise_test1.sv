
class constr_example;
rand bit [7:0] maxvl,minvl,medvl;
constraint  range_exp{minvl > 0;medvl >minvl && medvl <maxvl;maxvl <128;}

endclass;
module tb1;
constr_example ex1;
initial begin
	ex1  = new();
	ex1.randomize();
	$display("the minvl = %0d,medvl =%0d,maxvl=%0d",ex1.minvl,ex1.medvl,ex1.maxvl);
end
endmodule
//the minvl = 18,medvl =42,maxvl=109
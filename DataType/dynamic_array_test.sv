
module example1;
	int dyn1[];
	int dyn2[];
initial begin
	dyn1=new[5];
	dyn1={1,2,3,4,5};
   	$display("dyn1 = %p",dyn1);
	foreach(dyn1[i]) begin
		$display("dyn1[%0d] = %0d",i,dyn1[i]);
	end
	//copy method 
 	//1st method all elements in dyn1 will be delete 
	dyn2=dyn1;
	$display("dyn2 = %p",dyn2);
	$display("dyn1 = %p",dyn1);
	dyn2[3]=2; //dyn2 change dyn2 not change
	$display("dyn2 = %p",dyn2);
	$display("dyn1 = %p",dyn1);
	dyn1[3]=2; //dyn1 change => dyn2 change
	$display("dyn2 = %p",dyn2);
	$display("dyn1 = %p",dyn1);
	//tang kinh thuoc
	dyn1=new[10]; //the previous elements will be erasesed;

	dyn2=new[10](dyn2);  ////the previous elements will be stored;
	$display("dyn2 = %p",dyn2);
	$display("dyn1 = %p",dyn1);
	//.size()
	$display("the size of dyn2 is : %d",dyn2.size());
	//.delete()
	dyn2.delete();
	$display("dyn2 = %p",dyn2);
   	
end


endmodule 

module example2;


endmodule 
module example3;



endmodule 
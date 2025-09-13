
class example_class1;
    rand bit [7:0] random_var1;   //regular random
    randc bit [3:0] random_var2;  //cycle random gia tri moi lan khac nhau va sau khi co toan bo gia tri
                                  // thi se quay ve lap lai
endclass 
class example_class2;
    rand bit [7:0] random_var1;
    function void pre_randomize();
        $display("Preparing for randomization...");
        
    endfunction void post_randomize();
        $display("Completed randomization.");

    function void 
    endfunction 
                       
endclass 
module test_rand_inclass;
    initial begin
    example ex = new();
    repeat(10) begin
        if(ex.randomize()) begin
            $display("RANDOMIZE SUCCESSFUL random_var1 = %0d|random_var2 = %0d",ex.random_var1,ex.random_var2);

        end else $display("FAIL TO RANDOMIZE");
    end

    end
endmodule 


module example1;
   bit [7:0] data;
   initial begin
     data = 8'b10101000;
     $display("the values of data is: %b",data);
     foreach(data[i]) begin
       $display("data[%d]=%b",i,data[i]);
     end
  
   end
endmodule 

module example2;
   bit [3:0][7:0] data1;
   initial begin
     data1 = 32'habcd_efab;
     $display("the values of data1 is: %h",data1);
     foreach(data1[i]) begin
       $display("data1[%d]=%h",i,data1[i]);
     end
   
   end

endmodule 
module example3;
    bit [2:0][3:0][7:0] data2;
    initial begin
      data2 = 96'hffffff_aaaaaa_bbbbbb_ffffff_aaaaaa_bbbbbb;
      $display("the values of data2 is: %h",data2);
      foreach(data2[i]) begin
           $display("data2[%d]=%h",i,data2[i]);

      foreach(data2[i][j]) begin
            $display("data2[%d][%d]=%h",i,j,data2[i][j]);
       
      end
      end



    end
 


endmodule 
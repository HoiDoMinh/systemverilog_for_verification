//packed array: bit,logic,reg
module packed_array_1D;
   bit [7:0] m_data;
   initial begin
       m_data = 8'h8A;
   for(int i=0;i<$size(m_data);i++) begin
      $display("m_data[%0d] = %b", i, m_data[i]);
   end
   end 
endmodule 
module packed_array_2D;
   bit [3:0][7:0] m_data1;
   initial begin
       m_data1 = '{8'h8A, 8'hB1, 8'hC2, 8'hD3};
   
   for(int i=0;i<$size(m_data1);i++) begin
      for(int j=0;j<$size(m_data1[i]);j++) begin
         $display("m_data1[%0d][%0d] = %b", i, j, m_data1[i][j]);
      end
   end
   end

endmodule

module unpacked_array1; 
  // 1 int =32bits
  int a[1:0];
  initial begin
    for(int i=0;i<$size(a);i++) begin
      a[i] = i;
      $display("a[%0d] = %0d", i, a[i]);
    end
  end

endmodule 
module unpacked_array2; 
  // có thể dùng forech loop để nhanh hơn
  int arr1D[4:0];
  initial begin
    arr1D='{40,45,33,22,11};
    foreach (arr1D[i]) begin
      $display("arr1D[%0d] = %0d",i,arr1D[i]);
    end
  end

endmodule 
module unpacked_array3; 
  int arr2D[3:0][3:0];
  //hoặc int arr2D[4:0][4:0] = '{'{3,4,5,1},'{3,5,2,1},'{12,55,67,78},'{12,45,67,100}};
  initial begin

   foreach(arr2D[i,j]) begin
      arr2D[i][j] = (i + 1) * 10 + j;
   end
   arr2D[4:0][4:0] = '{'{3,4,5,1},'{3,5,2,1},'{12,55,67,78},'{12,45,67,100}};
    foreach (arr2D[i,j]) begin
      $display("arr2D[%0d][%0d] = %0d",i,j,arr2D[i][j]);
    end
  end

endmodule 



module combi_array;
     

endmodule 









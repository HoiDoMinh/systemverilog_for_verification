module test1;
    int dynamic_array[];
    initial begin
        dynamic_array = new[4];
        dynamic_array = '{4,52,33,11};
        foreach (dynamic_array[i]) begin
            $display("dynamic_array[%0d]=%0d",i,dynamic_array[i]);
        end
 
    end

endmodule

// có hai cách thay đổi kích thước của dynamic_arr[5] thành dynamic_arr[10]
// C1 : tăng kích thước và xoá toàn bộ các giá trị hiện có  dynamic_arr = new[10];

// C2 : tăng kích thước và giữ nguyên các giá trị hiện có   dynamic_arr = new[5](dynamic_arr);
module test2;
    string fruits[];
    initial begin
       fruits = new[4];
       fruits = '{"orange","apple","cherry","mango"};
       $display("size of fruits = %0d",fruits.size());
       foreach (fruits[i]) begin
          $display("fruits[%d]=%s",i,fruits[i]);
       end

       fruits.delete();
       $display("size of fruits = %0d",fruits.size());
    end
endmodule

module test3;
    int arr[];
    int id[];
    initial begin
       arr = new[6];
       arr = '{1,2,3,4,5,6};
       id = arr;
       foreach(id[i]) begin
           $display("id[%0d] = %0d",i,id[i]);
       end
       $display ("id = %p", id);
       id = new[id.size()+1](sid);
       id[id.size()-1] = 7;
       foreach(id[i]) begin
           $display("id[%0d] = %0d",i,id[i]);
       end
       $display ("New id = %p", id);
       // Display size of both arrays
       $display ("arr.size() = %0d, id.size() = %0d", arr.size(), id.size());
    end

endmodule
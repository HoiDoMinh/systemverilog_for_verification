//khong the khoi tao truc tiep ma chi thong qua lop dan xuat
virtual class base_trans;
bit [31:0] data;
int id;
function void display();
    $display("Base value: id=%0h data=%0h",id,data);
endfunction
endclass
class sub_trans extends base_trans;

endclass
module virtual_class_ex;
    initial begin
        sub_trans s_tr;
        s_tr = new();
        s_tr.data = 5;
        s_tr.id = 1;
        s_tr.display();
    end
endmodule


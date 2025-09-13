
module test1;
    integer v;
    initial begin
        for(int i=0;i<10;i++) begin
            if(randomize(v)) begin
                $display("randomization succesfull v=%0d",v);
            end else $display("fail");

        end
    end
endmodule
`define START_RANGE 35
`define END_RANGE 35
class seq_item #(parameter int p1=10,p2=20);
    rand bit[7:0] value1;
    rand bit[7:0] value2;
    rand bit[7:0] value3;
    rand bit[7:0] value4;
    rand bit[7:0] value5;
    rand bit[7:0] value6;
    rand bit[7:0] value7;
    
    constraint value1_c {value1 inside {[10:20]};}
    constraint value2_c {value2 inside {40,70,80};}
    constraint value3_c {value3 inside {[10:20],40,70,80,[25:50]};}
    constraint value4_c {!(value4 inside {[100:200]});}
    constraint value5_c {value5 inside {[value1:value2]};}
    constraint value6_c {value6 inside {[`START_RANGE:`END_RANGE]};}
    constraint value7_c {value7 inside {[p1:p2]};}

endclass

module constraint_ex;
seq_item #(100,200) item;
initial begin
    item = new();
        repeat(5) begin
            item.randomize();
            $display("value1=%0d|value2=%0d|value3=%0d|value4=%0d|value5=%0d|value6=%0d|value7=%0d|",item.value1,item.value2,
            item.value3,item.value4,item.value5,item.value6,item.value7);
        end
end

endmodule
/*
# KERNEL: value1=11|value2=40|value3=46|value4=29|value5=26|value6=35|value7=170|
# KERNEL: value1=13|value2=70|value3=34|value4=215|value5=28|value6=35|value7=147|
# KERNEL: value1=15|value2=80|value3=44|value4=55|value5=65|value6=35|value7=186|
# KERNEL: value1=16|value2=80|value3=10|value4=54|value5=41|value6=35|value7=170|
# KERNEL: value1=18|value2=70|value3=11|value4=40|value5=24|value6=35|value7=155|
# KERNEL: randomization succesfull v=-2132791684
# KERNEL: randomization succesfull v=1044405142
# KERNEL: randomization succesfull v=-1023816396
# KERNEL: randomization succesfull v=-887621207
# KERNEL: randomization succesfull v=-1995599674
# KERNEL: randomization succesfull v=2114203276
# KERNEL: randomization succesfull v=2104305575
# KERNEL: randomization succesfull v=-775425712
# KERNEL: randomization succesfull v=1964532311
# KERNEL: randomization succesfull v=1652700489
# KERNEL: Simulation has finished. There are no more test vectors to simulate.
*/
// Code your testbench here
// or browse Examples
module tb_sequence1001;
  reg clk,rst;
  reg x;
  wire y;
  always #5 clk=~clk;
  
  sequence_1001 uut(.clk(clk),.rst(rst),.x(x),.y(y));
    initial 
      begin
        $dumpfile("sequence_1001.vcd");
        $dumpvars(0, tb_sequence1001);
        clk=0;rst=1;x=0;
        #10 rst=0;
        #10 x=1;
        #10 x=1;
        #10 x=0;
        #10 x=0;
        #10 x=1;
        #10 x=1;
        #10 x=0;
        #10 x=0;
        #10 x=1;
        #10 x=0;
        #10 x=0;
        #10 x=1;
        #10 x=1;
        #10 x=1;
        #10 x=1;
        #10 x=1;
        #20 $finish;
      end
endmodule
  
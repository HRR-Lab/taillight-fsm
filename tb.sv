`timescale 1ns/1ps
module tb;
  reg clk=0, reset_n=1, left=0, right=0;
  wire [5:0] lamps;
  controller dut(.*);
  always #5 clk = ~clk;
  task automatic check(input [5:0] expected);
    if (lamps !== expected) $fatal(1, "expected %b, saw %b",expected,lamps);
  endtask
  task automatic tick(input [1:0] request, input [5:0] expected);
    {left,right}=request;
    @(posedge clk); #1; check(expected);
  endtask
  initial begin
    $dumpfile("lamps.vcd"); $dumpvars(0,tb);
    #1; reset_n=0; #1; check(0); reset_n=1;
    tick(0,0);
    tick(2,32); tick(1,48); tick(0,56); tick(1,0);
    tick(1,4); tick(2,6); tick(0,7); tick(0,0);
    tick(3,32); #1; reset_n=0; #1; check(0);
    $display("PASS: 12 checks"); $finish;
  end
endmodule

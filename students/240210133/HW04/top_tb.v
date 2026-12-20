`timescale 1ns/1ps
module top_tb;
reg [7:0] zkb;
reg [7:0] zq;
wire clk;

clk_gen_o u_clk_gen_o(zkb,zq,clk);

initial
begin
	$dumpfile("top_tb.vcd");
	$dumpvars(0,top_tb);
	zkb=8'd50;
	zq=8'd20;
	#200 zkb=8'd25;
	zq=8'd40;
	#400 zkb=8'd80;
	zq=8'd100;
	#1000 $finish;
end
endmodule

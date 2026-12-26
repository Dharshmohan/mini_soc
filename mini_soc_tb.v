`timescale 1ns/1ps
module mini_soc_tb;
reg clk;
reg rst;
reg alu_sel;
reg mux_sel;
wire [1:0] soc_out;

mini_soc uut (
	.clk(clk),
	.rst(rst),
	.alu_sel(alu_sel),
	.mux_sel(mux_sel),
	.soc_out(soc_out)
);
always #5 clk = ~clk;
initial begin
	$dumpfile("mini_soc.vcd");
	$dumpvars(0,mini_soc_tb);
	clk = 0;
	rst = 1;
	alu_sel = 0;
	mux_sel = 0;

	#20;
	rst = 0;

	#50;
	mux_sel = 1;
	alu_sel = 0;

	#50;
	alu_sel = 1;

	#50;
	mux_sel = 0;
	
	#50;
	$finish;
end

	initial begin
		$monitor("time=%0t | rst=%b | alu_sel=%b |mux_sel=%b | out=%b", $time, rst, alu_sel, mux_sel, soc_out);
	end
	endmodule

/*数据寄存器*/
module dr(din, clk,rst, drload, dout);
input clk,rst,drload;
input [7:0] din;
output reg[7:0] dout;
always@(posedge clk or negedge rst)
begin
	if(rst==0)
		dout <= 0;
	else if(drload)
		dout <= din;
end
endmodule
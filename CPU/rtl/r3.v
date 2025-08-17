/*r3通用寄存器*/
module r3(din, clk, rst,r3load, dout);
input clk,rst,r3load;
input [7:0] din;
output reg[7:0] dout;
always@(posedge clk or negedge rst)
begin
	if(rst==0)
		dout <= 0;
	else if(r3load)
		dout <= din;
end
endmodule
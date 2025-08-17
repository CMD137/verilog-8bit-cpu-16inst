/*程序计数器，输出当前执行的指令地址*/
module pc(din, clk, rst,pcload, pcinc, dout);
input [7:0]din;
input clk,rst,pcload,pcinc;
output reg[7:0]dout;
always@(posedge clk or negedge rst)
begin
	if(!rst)
		dout <= 0;
	else if(pcload)
		dout <= din;
	else if(pcinc)
		dout <= dout + 8'd1;
end
endmodule
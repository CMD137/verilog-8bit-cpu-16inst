/*地址寄存器，输出读写存储器的地址*/
module ar(din, clk, rst,arload, dout);
input[7:0] din;
input clk,rst,arload;
output reg [7:0]dout;
always@(posedge clk or negedge rst)
begin
	if(rst==0)
		dout <= 0;
	else if(arload)
		dout <= din;
end	
endmodule
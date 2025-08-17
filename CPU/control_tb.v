`timescale 1ns / 1ns

// 修改测试平台模块名为 control_tb，避免与被测试模块同名
module control_tb();

// 定义输入信号
reg [7:0] din;
reg clk;
reg rst;
reg z;
reg [1:0] cpustate;

// 定义输出信号
wire read,write,arload,pcinc,pcload,drload,irload,r0load,r1load,r2load,r3load,xload,yload,zload,pcbus,drbus,r1bus,r0bus,r2bus,r3bus,ybus,membus,busmem,clr;
wire [2:0]alus;

// 实例化要测试的control模块（这里被测试模块名还是 control，是正确的模块引用）
control uut (
  .din(din),
  .clk(clk),
  .rst(rst),
  .z(z),
  .cpustate(cpustate),
  .read(read),
  .write(write),
  .arload(arload),
  .pcinc(pcinc),
  .pcload(pcload),
  .drload(drload),
  .irload(irload),
  .alus(alus),
  .r0load(r0load),
  .r1load(r1load),
  .r2load(r2load),
  .r3load(r3load),
  .xload(xload),
  .yload(yload),
  .zload(zload),
  .pcbus(pcbus),
  .drbus(drbus),
  .r1bus(r1bus),
  .r0bus(r0bus),
  .r2bus(r2bus),
  .r3bus(r3bus),
  .ybus(ybus),
  .membus(membus),
  .busmem(busmem),
  .clr(clr)
);

// 测试过程
initial
begin
    // 初始化输入信号
    clk = 1;
    rst = 1;
    z = 0;
    cpustate = 2'b01;    
end

// 每15个时间单位打印一次alus
initial begin
    // 打印标题
    $display("Time\talus");
    // 每15个时间单位打印一次alus
    forever begin
        #20;  // 等待50个时间单位
        $display("%t\t%b", $time, alus);
    end
end

always #10 clk=~clk;
initial
begin
	 #10 rst = 0;
	 #10 rst = 1;
	 #20 din = 8'b00110000;
	 #20 din = 8'b00110100;
	 #20 din = 8'b00111000;	
	 #20 din = 8'b00010100;
	 #20 din = 8'b00100100;
	 #20 din = 8'b01001101;
	 #20 din = 8'b01010100;
	 #20 din = 8'b01100111;
	 #20 din = 8'b01110100;
	 #20 din = 8'b10000100;
	 #20 din = 8'b10010010;
	 #20 din = 8'b10100000;
	 #20 din = 8'b00000000;
	 #20 cpustate=2'b11;
	 #20 din = 8'b00000000;
	 #20 din = 8'b00110000;
	 #20 din = 8'b00110100;
	 #20 din = 8'b00111000;
	 #20 din = 8'b00010100;
	 #20 din = 8'b00100100;
	 #20 din = 8'b01001101;		
	 #20 din = 8'b01010100;
	 #20 din = 8'b01100111;
	 #20 din = 8'b01110100;
	 #20 din = 8'b10000100;
	 #20 din = 8'b10010010;
	 #20 din = 8'b10100000;
	 #20 din = 8'b00000000;
	 #20 $finish;
end
endmodule
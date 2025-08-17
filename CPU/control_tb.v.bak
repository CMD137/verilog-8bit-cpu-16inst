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
wire [2:0] alus;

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

// 时钟信号生成
always #10 clk = ~clk;  // 这里假设时钟周期为10ns，可根据实际需求调整

// 测试过程
initial
begin
    // 初始化输入信号
    clk = 0;
    rst = 1;
    z = 0;
    cpustate = 2'b01;
    din = 8'b00110000;

    
end

endmodule
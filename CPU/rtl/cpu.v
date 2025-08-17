/*CPU
modified by zhy 2024.11
增加了irout输出，用于控制light_show.v文件中rs和rd的值*/



//省略号中是自行设计的控制信号，需要自行补充
module cpu(data_in,clk_quick,clk_slow,clk_delay,rst,SW_choose,A1,cpustate,addr,data_out,r0dbus,r1dbus,r2dbus,r3dbus,arload,pcload,pcinc,pcbus,drload,drbus,irload,r0load,r0bus,r1load,r1bus,r2load,r2bus,r3load,r3bus,xload,yload,ybus,zload,zout,read,write,membus,busmem,clr,irout);
input[7:0] data_in;
input clk_quick,clk_slow,clk_delay;
input rst;
input SW_choose,A1;
input [1:0] cpustate;

output [7:0] addr; 
output [7:0] data_out;
output [7:0] r0dbus;//r0
output [7:0] r1dbus;//r1
output [7:0] r2dbus;//r2
output [7:0] r3dbus;//r3
output [7:0] irout;
//补充自行设计的控制信号的端口说明，都是output
output arload,pcload,pcinc,pcbus,drload,drbus,irload,r0load,r0bus,r1load,r1bus,r2load,r2bus,r3load,r3bus,xload,yload,ybus,zload,zout,read,write,membus,busmem,clr;


wire[2:0] alus;
wire clk_choose,clk_run;
wire[7:0] dbus,pcdbus;
wire[7:0]drdbus,ydbus,xout;

//定义一些需要的内部信号，请补充
wire[7:0] aluout;//alu计算结果，送往z，y

//qtsj(clk_quick,clk_slow,clk_delay,clr,rst,SW_choose,A1,cpustate,clk_run,clk_choose);
qtsj qtdl(.clk_quick(clk_quick),.clk_slow(clk_slow),.clk_delay(clk_delay),.clr(clr),.rst(rst),.SW_choose(SW_choose),.A1(A1),.cpustate(cpustate),.clk_run(clk_run),.clk_choose(clk_choose));
//ar(din, clk, rst,arload, dout);
ar mar(.din(dbus),.clk(clk_choose),.rst(rst),.arload(arload),.dout(addr));
//pc(din, clk, rst,pcload, pcinc, dout);
pc mpc(.din(dbus),.clk(clk_choose),.rst(rst),.pcload(pcload),.pcinc(pcinc),.dout(pcdbus));
//dr(din, clk,rst, drload, dout);补充dr实例化语句
dr mdr(.din(dbus),.clk(clk_choose),.rst(rst),.drload(drload),.dout(drdbus)); 
//ir(din,clk,rst,irload,dout);补充ir实例化语句
ir mir(.din(drdbus),.clk(clk_choose),.rst(rst),.irload(irload),.dout(irout)); 
//r0(din, clk, rst,r0load, dout);补充r0实例化语句
r0 mr0(.din(dbus),.clk(clk_choose),.rst(rst),.r0load(r0load),.dout(r0dbus)); 
//r1(din, clk, rst,r1load, dout);补充r1实例化语句
r1 mr1(.din(dbus),.clk(clk_choose),.rst(rst),.r1load(r1load),.dout(r1dbus)); 
//r2(din, clk, rst,r2load, dout);补充r2实例化语句
r2 mr2(.din(dbus),.clk(clk_choose),.rst(rst),.r2load(r2load),.dout(r2dbus)); 
//r3(din, clk, rst,r3load, dout);补充r3实例化语句
r3 mr3(.din(dbus),.clk(clk_choose),.rst(rst),.r3load(r3load),.dout(r3dbus)); 
// x(din, clk, rst,xload, dout);补充x实例化语句
x mx(.din(dbus),.clk(clk_choose),.rst(rst),.xload(xload),.dout(xout)); 
// y(din, clk, rst,yload, dout);补充y实例化语句
y my(.din(aluout),.clk(clk_choose),.rst(rst),.yload(yload),.dout(ydbus)); 
//alu(alus,x, bus, dout);补充alu实例化语句
alu malu(.alus(alus),.x(xout),.bus(dbus),.dout(aluout));
//z(din,clk,rst, zload,dout);补充z实例化语句，如果需要的话
z mz(.din(aluout),.clk(clk_choose),.rst(rst),.zload(zload),.dout(zout));
//control(din,clk,rst,z,cpustate,read,write,arload,pcinc,pcload,drload,irload,alus,r0load,r1load,r2load,r3load,xload,yload,zload,pcbus,drbus,r1bus,r0bus,r2bus,r3bus,ybus,membus,busmem,clr); ;补充control实例化语句
control mcontrol(.din(irout),.clk(clk_run),.rst(rst),.z(zout),.cpustate(cpustate),.read(read),.write(write),.arload(arload),.pcinc(pcinc),.pcload(pcload),.drload(drload),.irload(irload),.alus(alus),.r0load(r0load),.r1load(r1load),.r2load(r2load),.r3load(r3load),.xload(xload),.yload(yload),.zload(zload),.pcbus(pcbus),.drbus(drbus),.r1bus(r1bus),.r0bus(r0bus),.r2bus(r2bus),.r3bus(r3bus),.ybus(ybus),.membus(membus),.busmem(busmem),.clr(clr));

//allocate dbus
assign dbus=(pcbus)?pcdbus:8'bzzzzzzzz;
assign dbus=(drbus)?drdbus:8'bzzzzzzzz;


assign dbus=(r1bus)?r1dbus:8'bzzzzzzzz;
assign dbus=(r0bus)?r0dbus:8'bzzzzzzzz;
assign dbus=(r2bus)?r2dbus:8'bzzzzzzzz;
assign dbus=(r3bus)?r3dbus:8'bzzzzzzzz;

assign dbus=(ybus)?ydbus:8'bzzzzzzzz;

assign dbus=(membus)?data_in:8'bzzzzzzzz;
assign data_out=(busmem)?dbus:8'bzzzzzzzz;



endmodule

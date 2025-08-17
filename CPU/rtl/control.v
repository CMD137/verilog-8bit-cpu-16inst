/*组合逻辑控制单元，根据时钟生成为控制信号和内部信号*/
/*
输入：
       din：指令，8位，来自IR；
       clk：时钟信号，1位，上升沿有效；
       rst：复位信号，1位，与cpustate共同组成reset信号；
       cpustate：当前CPU的状态（IN，CHECK，RUN），2位；
       z：零标志，1位，零标志寄存器的输出，如果指令中涉及到z，可加上，否则可去掉；
输出：
      clr：清零控制信号
     自行设计的各个控制信号
*/

//这里是必做指令需要的控制信号
module control(din,clk,rst,z,cpustate,read,write,arload,pcinc,pcload,drload,irload,alus,r0load,r1load,r2load,r3load,xload,yload,zload,pcbus,drbus,r1bus,r0bus,r2bus,r3bus,ybus,membus,busmem,clr); 
input [7:0]din;
input clk;
input rst,z;
input [1:0] cpustate;
////补充输出端口说明
output read,write,arload,pcinc,pcload,drload,irload,r0load,r1load,r2load,r3load,xload,yload,zload,pcbus,drbus,r1bus,r0bus,r2bus,r3bus,ybus,membus,busmem,clr;
output reg [2:0]alus;

//parameter's define
wire reset;

//在下方补充自行定义的状态
wire fetch1,fetch2,fetch3;
wire nop1;
wire add1,add2,add3;
wire sub1,sub2,sub3;
wire inc1,inc2;
wire dec1,dec2;
wire and1,and2,and3;
wire or1,or2,or3;
wire not1,not2;
wire shl1,shl2,shl3;
wire mvr1;
wire lad1,lad2,lad3;
wire jmp1,jmp2;
wire mvrd1,mvrd2,mvrd3;
wire jmpz1,jmpz2;
wire jpnz1,jpnz2;
wire sto1,sto2,sto3;

//加上自行设计的指令，这里是译码器的输出，所以nop指令经译码器输出后为inop。
//类似地，add指令指令经译码器输出后为iadd；inac指令经译码器输出后为iinac，......
//在always中赋值
reg inop,iadd,isub,iinc,idec,iand,ior,inot,ishl,imvr,ilad,ijmp,imvrd,ijmpz,ijpnz,isto; 

//时钟节拍，8个为一个指令周期，t0-t2分别对应fetch1-fetch3，t3-t7分别对应各指令的执行周期，当然不是所有指令都需要5个节拍的。例如add指令只需要3个节拍：t3-t5
reg t0,t1,t2,t3,t4,t5,t6,t7; //时钟节拍，8个为一个cpu周期


// signals for the counter, 
wire clr;
wire inc;
//assign clk_choose = (SW_choose)?clk_quick:clk_slow;
assign reset = rst&(cpustate == 2'b11);
// assign signals for the cunter

//clr信号是每条指令执行完毕后必做的清零，下面clr赋值语句要修改，需要“或”各指令的最后一个周期
assign clr=nop1||add3||sub3||inc2||dec2||and3||or3||not2||shl3||mvr1||lad3||jmp2||mvrd3||jmpz2||jpnz2||sto3;
assign inc=~clr;

//generate the control signal using state information
//...
//取公过程
assign fetch1=t0;
assign fetch2=t1;
assign fetch3=t2;

//什么都不做的译码 NOP
assign nop1=inop&&t3;//inop表示nop指令，nop1是nop指令的执行周期的第一个状态也是最后一个状态，因为只需要1个节拍t3完成
//ADD
assign add1 = iadd&&t3;
assign add2 = iadd&&t4;
assign add3 = iadd&&t5;
//SUB 
assign sub1 = isub&&t3;
assign sub2 = isub&&t4;
assign sub3 = isub&&t5;
//INC
assign inc1 = iinc&&t3;
assign inc2 = iinc&&t4;
//DEC
assign dec1 = idec&&t3;
assign dec2 = idec&&t4;
//AND
assign and1 = iand&&t3;
assign and2 = iand&&t4;
assign and3 = iand&&t5;
//OR
assign or1 = ior&&t3;
assign or2 = ior&&t4;
assign or3 = ior&&t5;
//NOT
assign not1 = inot&&t3;
assign not2 = inot&&t4;
//SHL
assign shl1 = ishl&&t3;
assign shl2 = ishl&&t4;
assign shl3 = ishl&&t5;
//MVR
assign mvr1 = imvr&&t3;
//LAD
assign lad1 = ilad&&t3;
assign lad2 = ilad&&t4;
assign lad3 = ilad&&t5;
//JMP
assign jmp1 = ijmp&&t3;
assign jmp2 = ijmp&&t4;
//MVRD
assign mvrd1 = imvrd&&t3;
assign mvrd2 = imvrd&&t4;
assign mvrd3 = imvrd&&t5;
//JMPZ
assign jmpz1 = ijmpz&&t3;
assign jmpz2 = ijmpz&&t4;
//JPNZ
assign jpnz1 = ijpnz&&t3;
assign jpnz2 = ijpnz&&t4;
//STO
assign sto1 = isto&&t3;
assign sto2 = isto&&t4;
assign sto3 = isto&&t5;


//以下补充各条指令状态的表达式
//注意有关jmpz2与jpnz2指令需要和z，一起判断；特别的，如果不符合条件，则需要触发pcinc
assign arload =fetch1||lad1||lad2||jmp1||mvrd1||jmpz1||jpnz1||sto1 ;
assign pcload =jmp2||(z&&jmpz2)||(!z&&jpnz2) ;
assign pcinc =fetch2||lad2||mvrd2||(!z&&jmpz2)||(z&&jpnz2) ;
assign pcbus =fetch1||lad1|||jmp1||mvrd1||jmpz1||jpnz1 ;
assign drload =fetch2||mvrd2||sto2 ;
assign drbus = mvrd3||sto3;
assign irload =fetch3 ;
assign xload =add1||sub1||and1||or1||shl1 ;
assign yload =add2||sub2||inc1||dec1||and2||or2||not1||shl2 ;
assign ybus =add3||sub3||inc2||dec2||and3||or3||not2||shl3 ;
assign zload = add2||sub2||inc1||dec1||and2||or2||not1||shl2;
assign read =fetch2||lad2||lad3||jmp2||mvrd2||(z&&jmpz2)||(!z&&jpnz2) ;
assign write =sto3 ;
assign membus = fetch2||lad2||lad3||jmp2||mvrd2||(z&&jmpz2)||(!z&&jpnz2);
assign busmem =sto3 ;

//选择寄存器：
/*
[3:2]BUS: add2 sub2 inc1 dec1 and2 or2 not1 shl2 sto1
[1:0]BUS: add1 sub1 and1 or1 shl1 mvr1 sto2

[3:2]LOAD:add3 sub3 inc2 dec2 and3 or3 not2 shl3 mvr1 lad3 mvrd3
[1:0]LOAD:
*/
// r0bus - r3bus
assign r0bus=(( add2 || sub2 || inc1 || dec1 || and2 || or2 || not1 || shl2 || sto1) && (din[3:2] == 2'b00))||
             (( add1 || sub1 || and1 || or1  || shl1 || mvr1|| sto2)&& (din[1:0] == 2'b00))? 1'b1 : 1'b0;
assign r1bus=(( add2 || sub2 || inc1 || dec1 || and2 || or2 || not1 || shl2 || sto1) && (din[3:2] == 2'b01))||
             (( add1 || sub1 || and1 || or1  || shl1 || mvr1|| sto2)&& (din[1:0] == 2'b01))? 1'b1 : 1'b0;
assign r2bus=(( add2 || sub2 || inc1 || dec1 || and2 || or2 || not1 || shl2 || sto1) && (din[3:2] == 2'b10))||
             (( add1 || sub1 || and1 || or1  || shl1 || mvr1|| sto2)&& (din[1:0] == 2'b10))? 1'b1 : 1'b0;
assign r3bus=(( add2 || sub2 || inc1 || dec1 || and2 || or2 || not1 || shl2 || sto1) && (din[3:2] == 2'b11))||
             (( add1 || sub1 || and1 || or1  || shl1 || mvr1|| sto2)&& (din[1:0] == 2'b11))? 1'b1 : 1'b0;

// r0load - r3load
assign r0load = (add3 || sub3 || inc2 || dec2 || and3 || or3 || not2 || shl3 || mvr1 || lad3 || mvrd3 ) && (din[3:2] == 2'b00) ? 1'b1 : 1'b0;
assign r1load = (add3 || sub3 || inc2 || dec2 || and3 || or3 || not2 || shl3 || mvr1 || lad3 || mvrd3 ) && (din[3:2] == 2'b01) ? 1'b1 : 1'b0;
assign r2load = (add3 || sub3 || inc2 || dec2 || and3 || or3 || not2 || shl3 || mvr1 || lad3 || mvrd3 ) && (din[3:2] == 2'b10) ? 1'b1 : 1'b0;
assign r3load = (add3 || sub3 || inc2 || dec2 || and3 || or3 || not2 || shl3 || mvr1 || lad3 || mvrd3 ) && (din[3:2] == 2'b11) ? 1'b1 : 1'b0;


//以下补充各个控制信号的逻辑表达式，记得还需要写出alus的逻辑表达式

always@(*)
begin//只是alus译码,alus不由clk触发
    case(din[7:4])
    4'b0001: alus <= 3'b000;
    4'b0010: alus <= 3'b001;
    4'b0011: alus <= 3'b010;
    4'b0100: alus <= 3'b011;
    4'b0101: alus <= 3'b100;
    4'b0110: alus <= 3'b101;
    4'b0111: alus <= 3'b110;
    4'b1000: alus <= 3'b111;
    default: alus<=3'bz;
    endcase
end

always@(posedge clk or negedge reset)
begin
if(!reset)
    begin//各指令清零，以下已为nop指令清零，请补充其他指令，为其他指令清零
        inop<=0;
        iadd<=0;
        isub<=0;
        iinc<=0;
        idec<=0;
        iand<=0;
        ior<=0;
        inot<=0;       
        ishl<=0;
        imvr<=0;
        ilad<=0;
        ijmp<=0;
        imvrd<=0;   
        ijmpz<=0;
        ijpnz<=0;
        isto<=0;   
        //alus<=3'bzzz;
    end
else 
    begin
        //alus<=3'bzzz;
        case(din[7:4])  //译码
        4'b0000:  begin        //op为0000，是nop指令，因此这里inop的值是1，而其他指令应该清零，请补充为其他指令清零的语句
            inop<=1;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;    
            end
        4'b0001:  begin    
            //op为0001，应该是add指令，因此iadd指令为1，其他指令都应该是0。
            //后续各分支类似，只有一条指令为1，其他指令为0，以下分支都给出nop指令的赋值，需要补充其他指令 
            inop<=0;
            iadd<=1;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b000;
            end
        4'b0010:  begin        
            //op为0010，是sub指令。
            inop<=0;
            iadd<=0;
            isub<=1;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b001;
            end
        4'b0011:  begin    
            //op为0011，是inc指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=1;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b010;
            end
        4'b0100:  begin
            //op为0100，是dec指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=1;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b011;
            end
        4'b0101:  begin    
            //op为0101，是and指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=1;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b100;
            end
        4'b0110:   begin       
            //op为0110，是or指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=1;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b101;
            end
        4'b0111:   begin   
            //op为0111，是not指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=1;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b110;
            end
        4'b1000:   begin   
            //op为1000，是shl指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=1;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            //alus<=3'b111;
            end
        4'b1001:   begin   
            //op为1001，是mvr指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=1;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            end
        4'b1010:  begin   
            //op为1010，是lad指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=1;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            end
        4'b1011:  begin   
            //op为1011，是jmp指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=1;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            end
        4'b1100:  begin   
            //op为1100，是mvrd指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=1;
            ijmpz<=0;
            ijpnz<=0;
            isto<=0;
            end
        4'b1101:  begin   
            //op为1101，是jmpz指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=1;
            ijpnz<=0;
            isto<=0;
            end
        4'b1110:    begin   
            //op为1110，是jpnz指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=1;
            isto<=0;
            end
        4'b1111:    begin   
            //op为1111，是sto指令。
            inop<=0;
            iadd<=0;
            isub<=0;
            iinc<=0;
            idec<=0;
            iand<=0;
            ior<=0;
            inot<=0;       
            ishl<=0;
            imvr<=0;
            ilad<=0;
            ijmp<=0;
            imvrd<=0;
            ijmpz<=0;
            ijpnz<=0;
            isto<=1;
            end
        //如果还有分支，可以继续写，如果没有分支了，写上defuault语句 
        default:
        ;
        endcase
    end

end

/*——————8个节拍t0-t7————*/
always @(posedge clk or negedge reset)
begin
if(!reset) //reset清零
begin
    t0<=1;
    t1<=0;
    t2<=0;
    t3<=0;
    t4<=0;
    t5<=0;
    t6<=0;
    t7<=0;
end
else
begin
    if(inc) //运行
    begin
    t7<=t6;
    t6<=t5;
    t5<=t4;
    t4<=t3;
    t3<=t2;
    t2<=t1;
    t1<=t0;
    t0<=0;
    end
    else if(clr) //清零
    begin
    t0<=1;
    t1<=0;
    t2<=0;
    t3<=0;
    t4<=0;
    t5<=0;
    t6<=0;
    t7<=0;
    end
end

end
/*—————结束—————*/
endmodule
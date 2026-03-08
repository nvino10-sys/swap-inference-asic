`timescale 1ns/1ps
module swap_fc3_tb;
reg clk, rst_n;
reg signed [7:0] in0,in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15;
reg signed [7:0] in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31;
reg signed [7:0] in32,in33,in34,in35,in36,in37,in38,in39,in40,in41,in42,in43,in44,in45,in46,in47;
reg signed [7:0] in48,in49,in50,in51,in52,in53,in54,in55,in56,in57,in58,in59,in60,in61,in62,in63;
wire signed [23:0] out0,out1,out2,out3,out4,out5,out6,out7,out8,out9;
reg signed [23:0] e0,e1,e2,e3,e4,e5,e6,e7,e8,e9;
integer vec_num, pass_count, fail_count;
swap_fc3_top dut (
    .clk(clk),.rst_n(rst_n),
    .in0(in0),.in1(in1),.in2(in2),.in3(in3),.in4(in4),.in5(in5),.in6(in6),.in7(in7),
    .in8(in8),.in9(in9),.in10(in10),.in11(in11),.in12(in12),.in13(in13),.in14(in14),.in15(in15),
    .in16(in16),.in17(in17),.in18(in18),.in19(in19),.in20(in20),.in21(in21),.in22(in22),.in23(in23),
    .in24(in24),.in25(in25),.in26(in26),.in27(in27),.in28(in28),.in29(in29),.in30(in30),.in31(in31),
    .in32(in32),.in33(in33),.in34(in34),.in35(in35),.in36(in36),.in37(in37),.in38(in38),.in39(in39),
    .in40(in40),.in41(in41),.in42(in42),.in43(in43),.in44(in44),.in45(in45),.in46(in46),.in47(in47),
    .in48(in48),.in49(in49),.in50(in50),.in51(in51),.in52(in52),.in53(in53),.in54(in54),.in55(in55),
    .in56(in56),.in57(in57),.in58(in58),.in59(in59),.in60(in60),.in61(in61),.in62(in62),.in63(in63),
    .out0(out0),.out1(out1),.out2(out2),.out3(out3),.out4(out4),
    .out5(out5),.out6(out6),.out7(out7),.out8(out8),.out9(out9)
);
initial clk = 0;
always #5 clk = ~clk;
task check_vec;
    begin
        @(posedge clk); #1;
        if (out0===e0&&out1===e1&&out2===e2&&out3===e3&&out4===e4&&
            out5===e5&&out6===e6&&out7===e7&&out8===e8&&out9===e9) begin
            $display("PASS  Vector %0d", vec_num);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL  Vector %0d", vec_num);
            $display("  Expected: %0d %0d %0d %0d %0d %0d %0d %0d %0d %0d",e0,e1,e2,e3,e4,e5,e6,e7,e8,e9);
            $display("  Got:      %0d %0d %0d %0d %0d %0d %0d %0d %0d %0d",out0,out1,out2,out3,out4,out5,out6,out7,out8,out9);
            fail_count = fail_count + 1;
        end
    end
endtask
initial begin
    pass_count=0; fail_count=0; rst_n=0;
    {in0,in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,
     in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31,
     in32,in33,in34,in35,in36,in37,in38,in39,in40,in41,in42,in43,in44,in45,in46,in47,
     in48,in49,in50,in51,in52,in53,in54,in55,in56,in57,in58,in59,in60,in61,in62,in63}=0;
    @(posedge clk);@(posedge clk); rst_n=1; @(posedge clk);@(posedge clk);
    vec_num=0;e0=0;e1=0;e2=0;e3=0;e4=0;e5=0;e6=0;e7=0;e8=0;e9=0;
    check_vec;
    {in0,in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,
     in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31,
     in32,in33,in34,in35,in36,in37,in38,in39,in40,in41,in42,in43,in44,in45,in46,in47,
     in48,in49,in50,in51,in52,in53,in54,in55,in56,in57,in58,in59,in60,in61,in62,in63}={64{8'sh0A}};
    vec_num=1;e0=-3190;e1=-840;e2=-2190;e3=-3910;e4=-5100;e5=-1300;e6=-5180;e7=-2640;e8=-3400;e9=-1400;
    check_vec;
    {in0,in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,
     in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31,
     in32,in33,in34,in35,in36,in37,in38,in39,in40,in41,in42,in43,in44,in45,in46,in47,
     in48,in49,in50,in51,in52,in53,in54,in55,in56,in57,in58,in59,in60,in61,in62,in63}={64{8'shF6}};
    vec_num=2;e0=3190;e1=840;e2=2190;e3=3910;e4=5100;e5=1300;e6=5180;e7=2640;e8=3400;e9=1400;
    check_vec;
    in0=-10;in1=-9;in2=-8;in3=-7;in4=-6;in5=-5;in6=-4;in7=-3;
    in8=-2;in9=-1;in10=0;in11=1;in12=2;in13=3;in14=4;in15=5;
    in16=6;in17=7;in18=8;in19=9;in20=-10;in21=-9;in22=-8;in23=-7;
    in24=-6;in25=-5;in26=-4;in27=-3;in28=-2;in29=-1;in30=0;in31=1;
    in32=2;in33=3;in34=4;in35=5;in36=6;in37=7;in38=8;in39=9;
    in40=-10;in41=-9;in42=-8;in43=-7;in44=-6;in45=-5;in46=-4;in47=-3;
    in48=-2;in49=-1;in50=0;in51=1;in52=2;in53=3;in54=4;in55=5;
    in56=6;in57=7;in58=8;in59=9;in60=-10;in61=-9;in62=-8;in63=-7;
    vec_num=3;e0=2491;e1=-1992;e2=-1376;e3=736;e4=1061;e5=-4276;e6=344;e7=427;e8=143;e9=924;
    check_vec;
    in0=-60;in1=-53;in2=-46;in3=-39;in4=-32;in5=-25;in6=-18;in7=-11;
    in8=-4;in9=3;in10=10;in11=17;in12=24;in13=31;in14=38;in15=45;
    in16=52;in17=59;in18=-61;in19=-54;in20=-47;in21=-40;in22=-33;in23=-26;
    in24=-19;in25=-12;in26=-5;in27=2;in28=9;in29=16;in30=23;in31=30;
    in32=37;in33=44;in34=51;in35=58;in36=-62;in37=-55;in38=-48;in39=-41;
    in40=-34;in41=-27;in42=-20;in43=-13;in44=-6;in45=1;in46=8;in47=15;
    in48=22;in49=29;in50=36;in51=43;in52=50;in53=57;in54=-63;in55=-56;
    in56=-49;in57=-42;in58=-35;in59=-28;in60=-21;in61=-14;in62=-7;in63=0;
    vec_num=4;e0=-11511;e1=376;e2=3289;e3=3994;e4=1566;e5=4017;e6=-18148;e7=7727;e8=13941;e9=-7739;
    check_vec;
    $display("-----------------------------------");
    $display("SWAP fc3 Testbench: %0d/5 PASSED", pass_count);
    if (fail_count == 0) $display("ALL VECTORS PASS - SWAP fc3 verified");
    else $display("%0d VECTORS FAILED", fail_count);
    $display("-----------------------------------");
    $finish;
end
endmodule

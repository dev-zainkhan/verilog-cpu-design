
module _cpu_t_b;

    reg clk;

    wire [7:0] ir, ac, dr;
    wire [3:0] pc, ar, opcode;
    wire T0, T1, T2, T3, T4,T5,T6;

    updated_cpu_fetch CPU (
        .clk(clk), .ir(ir), .pc(pc), .ar(ar),
        .opcode(opcode), .dr(dr), .ac(ac),
        .T0(T0), .T1(T1), .T2(T2), .T3(T3), .T4(T4), .T5(T5), .T6(T6)
    );

    // clock
    initial clk = 0;
    always #5 clk = ~clk;

    // just run for 300ns then stop
    initial begin
       
     
    end

endmodule
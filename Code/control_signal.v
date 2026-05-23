module control_signal(
    input clk,
    input reset,
    output T0, T1, T2, T3,
           T4, T5, T6, T7,
           T8, T9, T10, T11,
           T12, T13, T14, T15
);

wire [3:0] count;

counter_4bit C1 (clk, reset, count);

dec4x1 D1 (
    T0, T1, T2, T3,
    T4, T5, T6, T7,
    T8, T9, T10, T11,
    T12, T13, T14, T15,count[3], count[2], count[1], count[0]
);

endmodule
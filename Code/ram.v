module ram (
        input clk,
    	input  [3:0] addr,
	input we,  
	input [7:0] data_in,
    	output [7:0] data_out
);
    reg [7:0] memory [0:15];

    initial begin
        memory[0]  = 8'b0010_1110;  // LOAD  14  ? AC <- M[14]
        memory[1]  = 8'b0011_1100;  // NOT   12  ? AC <- ~AC  (12 is unused by NOT)
        memory[2]  = 8'b0101_0110;  // BSA   6   ? M[6]<-PC, PC<-7
        memory[3]  = 8'b0110_1101;  // STORE 13  ? M[13] <- AC
        memory[4]  = 8'd0;          // empty
        memory[5]  = 8'd0;          // empty
        memory[6]  = 8'd0;          // empty (BSA saves return address here)
        memory[7]  = 8'b0100_0001;  // BUN   1   ? PC <- 1
        memory[8]  = 8'd0;          // empty
        memory[9]  = 8'd2;          // data: 2
        memory[10] = 8'd0;          // empty
        memory[11] = 8'd0;          // empty
        memory[12] = 8'd13;         // data: 13
        memory[13] = 8'd24;         // data: 24
        memory[14] = 8'd6;          // data: 6
        memory[15] = 8'd0;          // empty
    end

    assign data_out = memory[addr];
    always @(posedge clk) begin
        if (we) begin
            memory[addr] <= data_in;
        end
    end
endmodule
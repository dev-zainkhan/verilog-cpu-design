
// ============================================================
module updated_cpu_fetch(
    input clk,
    output reg [7:0] ir,
    output reg [3:0] pc,
    output reg [3:0] ar,
    output reg [3:0] opcode,
    output reg [7:0] dr,
    output reg [7:0] ac,
    output T0, T1, T2, T3, T4,T5,T6
);

  
    reg r;
    reg we;

    
    reg [7:0] data_in;
    wire [7:0] mem_data;
  
 

  
    wire  T7,
         T8, T9, T10, T11,
         T12, T13, T14, T15;

    // --------------------------------------------------------
    //  Sub-module instantiations (must be OUTSIDE always block)
    // --------------------------------------------------------
    control_signal CS(
        clk, r,
        T0,  T1,  T2,  T3,
        T4,  T5,  T6,  T7,
        T8,  T9,  T10, T11,
        T12, T13, T14, T15
    );

    
    ram RAM1(clk,ar,we,data_in, mem_data);

   
   

   
    initial begin
        r      = 1'b0;
        pc     = 4'b0000;
        ar     = 4'b0000;
        ir     = 8'b00000000;
        ac     = 8'b00000000;
        dr     = 8'b00000000;
        opcode = 4'b0000;
        we =0;
    end

    // --------------------------------------------------------
    //  Main timing state machine
    // --------------------------------------------------------
    always @(posedge clk) begin

        // ?? T0: FETCH ? put PC into AR so RAM can read that address
        if (T0) begin
            r  <= 1'b0;      // clear done flag to start a new cycle
            ar <= pc;
        end

        // ?? T1: FETCH ? read instruction from RAM, increment PC
        if (T1) begin
            ir <= mem_data;
            pc <= pc + 1;
        end

        // ?? T2: DECODE ? split instruction into opcode + address
        if (T2) begin
            opcode <= ir[7:4];   // upper 4 bits = opcode
            ar     <= ir[3:0];   // lower 4 bits = address
        end

        
        if (T3) begin
            case (ir[7:4])       

                4'b0011: begin   
                    ac <= ~ac;
                    r  <= 1'b1;
                end 
             4'b0101: begin   // BSA
                    we <= 1'b1;
                    data_in <= pc;
        end               
            endcase
        end

        
       if (T4) begin
    case (opcode)
        4'b0101: begin   // BSA
            we <= 1'b0;
            ar <= ar + 1;
        end
       
        4'b0100: begin   
                    pc <= ar;
                    r  <= 1'b1;
                end
        4'b0010: begin 
                  dr <= mem_data;   
                  end  // LOAD
                
       
    endcase
end

if (T5) begin
    case (opcode)
        4'b0101: begin   // BSA
            pc <= ar;
            r  <= 1'b1;   
        end
        4'b0010: begin 
                  ac  <= dr;   
                  r <= 1; 
                  end  
        
        
    endcase
end

        

    end
endmodule
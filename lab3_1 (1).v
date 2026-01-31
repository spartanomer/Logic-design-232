`timescale 1ns / 1ps

module md_flip_flop(
    input M,
    input D,
    input clk,
    output reg Q
);

    initial Q = 1;
    always @(posedge clk) begin
        case ({M, D})
            2'b00: Q <= 0;
            2'b01: Q <= ~Q;
            2'b10: Q <= ~Q;
            2'b11: Q <= 1;
        endcase
    end

endmodule

module ic4706(
    input A1,
    input A2,
    input A3,
    input clk,
    output S3,
    output S4,
    output Z
);
    
    wire S1,S2,S5,S6;
    
    assign S1=A1^A2;
    assign S2=A2 & A3;
    assign S5=S4 ^ ~A1;
    assign S6=~(S5 ^ ~A2);
    assign Z=~(S6 & ~A3);

    md_flip_flop md1(S1, ~A3, clk, S3);
    md_flip_flop md2(S3, S2, clk, S4);

endmodule
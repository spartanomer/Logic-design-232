`timescale 1ns / 1ps

module ROLM (
    input [2:0] addr,
    output reg [7:0] dataOut
);

    always@(*) begin
        case(addr)
            3'b000 : dataOut = 8'b11011011;
            3'b001 : dataOut = 8'b10101010;
            3'b010 : dataOut = 8'b01111110;
            3'b011 : dataOut = 8'b00001111;
            3'b100 : dataOut = 8'b10011001;
            3'b101 : dataOut = 8'b11100011;
            3'b110 : dataOut = 8'b01010101;
            3'b111 : dataOut = 8'b00110011;
        endcase
    end 

endmodule



module IDS (
    input mode,                     // 0 for write, 1 for read
    input [2:0] addr,               // RAM address
    input [1:0] operation,          // Operation code
    input [7:0] dataIn,             // Input data
	 input [7:0] romData,			// Data from ROM used in operations
    input CLK,                      // Clock signal
    output reg [7:0] dataOut        // Output data
);

    reg [7:0] memory[0:7];
	 integer i;
	 initial begin
		
		for (i = 0; i < 8; i = i + 1) begin
			memory[i] = 8'b00000000;
		end
	end

    always@(posedge CLK) begin
        if (mode == 1'b0) begin
            case(operation) 
                2'b00 : memory[addr] <= romData + dataIn;
                2'b01 : memory[addr] <= dataIn - romData;
                2'b10 : memory[addr] <= 8'b00000000;
                2'b11 : memory[addr] <= 8'b11111111; 
            endcase
        end       
    end

    always @(*) begin
      if (mode == 1'b1) begin
        dataOut = memory[addr];
      end
    end

endmodule


module Incremental_Memory_System (
    input mode,                          // 0 for write, 1 for read
    input [2:0] systemAddr,              // System address
    input [1:0] operation,               // Operation code
    input [7:0] dataIn,                  // System data input
    input CLK,                           // Clock signal
    output [7:0] systemOutput            // System output
);

    wire [7:0] romData;

    ROLM rolm1(systemAddr, romData);

    IDS ids1(mode, systemAddr, operation, dataIn, romData, CLK, systemOutput);
    
endmodule
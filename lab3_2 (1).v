`timescale 1ns / 1ps 
module lab3_2(
    	input [4:0] money,
		input CLK, 
		input [1:0] selectedMethod,  
    	input businessAvailability,
		output reg [4:0] moneyLeft,
		output reg [5:0] seatLeft,
		output reg seatUnavailable,
    	output reg invalidBusinessSeat,
    	output reg selectedSeatUnavailable,
    	output reg insufficientFund,
    	output reg seatReady
	);
	 
	 
	   reg [5:0] bus_seats ;
		reg [5:0] train_normal ;
		reg [5:0] train_business ;
		reg [5:0] plane_normal ;
		reg [5:0] plane_business ;
	 
	 
	 
		initial begin
		
		 bus_seats = 6'd40;
		 train_normal = 6'd30;
		 train_business = 6'd20;
		 plane_normal = 6'd30;
		 plane_business = 6'd5;
		end 

    always @(posedge CLK) begin
    	seatUnavailable = 0;
    	invalidBusinessSeat = 0;
    	selectedSeatUnavailable = 0;
    	insufficientFund = 0;
    	seatReady = 0;
        
    	
    	case(selectedMethod)
    		2'b00:begin
                seatLeft = bus_seats;
    			if(bus_seats == 0)begin
					moneyLeft=money;
    				seatUnavailable = 1;
				end
    			else if (businessAvailability == 1) begin
					moneyLeft=money;
    				invalidBusinessSeat = 1;
				end
    			else if (money < 5) begin
					moneyLeft=money;
    				insufficientFund =1;
				end
    			else begin
    				seatReady = 1;
    				moneyLeft = money - 5;
    				seatLeft = bus_seats - 1;
    				bus_seats = bus_seats -1;
    			end
    		end
    		2'b01:begin
            if (businessAvailability == 0) begin
					moneyLeft=money;
			      seatLeft = train_normal;
				end
		      else if (businessAvailability == 1) begin
		            seatLeft = train_business;
					moneyLeft=money;
				end
    			if(train_normal + train_business == 0) begin
    				seatUnavailable = 1;
				end
    			else if (businessAvailability == 0 && train_normal == 0) begin
					moneyLeft=money;
    				selectedSeatUnavailable = 1;
				end
    			else if (businessAvailability == 1 && train_business == 0) begin
    				selectedSeatUnavailable = 1;
					moneyLeft=money;
				end
    			else if (businessAvailability == 0 && money < 10) begin
					moneyLeft=money;
    				insufficientFund =1;
				end
    			else if (businessAvailability == 1 && money < 15) begin
    				insufficientFund =1;
					moneyLeft=money;
				end
    			else begin
    				seatReady = 1;
    				if(businessAvailability == 0) begin
    					moneyLeft = money - 10;
    					seatLeft = train_normal -1;
    					train_normal = train_normal -1;
    				end
    				else begin
    					moneyLeft = money - 15;
    					seatLeft = train_business -1;
    					train_business = train_business -1;
    				end
    			end
    		end
    		
    		2'b11:begin
            if (businessAvailability == 0) begin
					moneyLeft=money;
			      seatLeft = plane_normal;
				end
		      else if (businessAvailability == 1)begin
					moneyLeft=money;
		         seatLeft = plane_business;
				end
    			if(plane_normal + plane_business == 0) begin
					moneyLeft=money;
    				seatUnavailable = 1;
				end
    			else if (businessAvailability == 0 && plane_normal == 0) begin
					moneyLeft=money;
    				selectedSeatUnavailable = 1;
				end
    			else if (businessAvailability == 1 && plane_business == 0) begin
					moneyLeft=money;
    				selectedSeatUnavailable = 1;
				end
    			else if (businessAvailability == 0 && money < 15) begin
					moneyLeft=money;
    				insufficientFund =1;
				end
    			else if (businessAvailability == 1 && money < 25)begin
					moneyLeft=money;
    				insufficientFund =1;
				end
    			else begin
    				seatReady = 1;
    				if(businessAvailability == 0) begin
    					moneyLeft = money - 15;
    					seatLeft = plane_normal -1;
    					plane_normal = plane_normal -1;
    				end
    				else begin
    					moneyLeft = money - 25;
    					seatLeft = plane_business -1;
    					plane_business = plane_business -1;
    				end
    			end
    		end
    	endcase
    	
    end
endmodule
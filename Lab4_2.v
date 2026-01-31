`timescale 1ns / 1ps

module TransportationSystem(
    input [1:0] mode,         // Modes: 00 for Registration, 01 for Check-In, 10 for Search
    input [1:0] method,       // Transportation method (Bus, Train, Airplane, High-Speed Train)
	 input [3:0] seatNumber,   // 4-bit seat number (0000 to 1111)
    input CLK,                // Clock signal
    output reg [1:0] selectedMethod, // Shows user-selected method
    output reg [5:0] seatLeft,        // Number of available seats in the selected method
    output reg registered,            // Indicates if a passenger is registered
    output reg checkInStatus,         // Indicates if a passenger has checked in
    output reg alreadyRegistered,     // Indicates if a passenger is already registered
    output reg notRegistered,         // Indicates if a passenger is not registered
    output reg seatUnavailable,       // Indicates if the selected seat is unavailable
    output reg alreadyCheckedIn       // Indicates if a passenger has already checked in
);
	
    reg [1:0] rg_bus [15:0];
    reg [1:0] rg_train [14:0];
    reg [1:0] rg_plane[14:0];
    reg [1:0] rg_hightrain [15:0]; 

    reg [5:0] bus_seats;
    reg [5:0] train_seats;
    reg [5:0] plane_seats;
    reg [5:0] hightrain_seats;


	 
    integer lutfenbit;
    initial
        begin 
            for (lutfenbit = 0; lutfenbit < 16; lutfenbit = lutfenbit + 1)
                begin
                    rg_bus[lutfenbit] = 2'b00;
                    rg_hightrain[lutfenbit] = 2'b00;
                end
            for (lutfenbit = 0; lutfenbit < 15; lutfenbit = lutfenbit + 1)
                begin
                    rg_train[lutfenbit] = 2'b00;
                    rg_plane[lutfenbit] = 2'b00;
                end

            bus_seats = 5'd16;
            train_seats = 5'd15;
            plane_seats = 5'd15;
            hightrain_seats = 5'd16;

	end
	 
    always @(posedge CLK) begin
        registered = 0;
        checkInStatus = 0;
        alreadyRegistered = 0;
        notRegistered = 0;
        seatUnavailable = 0;
        alreadyCheckedIn = 0;
		selectedMethod = method;
        
		  case (mode)
            2'b00: begin //kayıta bak
                case (method)
                    2'b00:begin //bus
                        if(bus_seats == 0)begin
                            seatUnavailable = 1;
                            seatLeft = bus_seats;
                        end
                        else if (rg_bus[seatNumber] >= 1)begin
                            alreadyRegistered = 1;
                            seatLeft = bus_seats;
                        end
                        else begin
                            registered = 1;
                            rg_bus[seatNumber] = 1;
                            bus_seats = bus_seats - 1;
                            seatLeft = bus_seats;
                        end
                    end

                    2'b01:begin //train
                        if(seatNumber == 6'd15 || train_seats == 6'd0)begin
                            seatUnavailable = 1;
                            seatLeft = train_seats;
                        end
                        else if (rg_train[seatNumber] >= 1)begin
                            alreadyRegistered = 1;
                            seatLeft = train_seats;
                        end
                        else begin
                            registered = 1;
                            rg_train[seatNumber] = 1;
                            train_seats = train_seats - 1;
                            seatLeft = train_seats;
                        end
                    end

                    2'b11:begin //plane
                        if(seatNumber == 6'd15 || plane_seats == 6'd0)begin
                            seatUnavailable = 1;
                            seatLeft = plane_seats;
                        end
                        else if (rg_plane[seatNumber] >= 1)begin
                            alreadyRegistered = 1;
                            seatLeft = plane_seats;
                        end
                        else begin
                            registered = 1;
                            rg_plane[seatNumber] = 1;
                            plane_seats = plane_seats - 1;
                            seatLeft = plane_seats;
                        end
                    end

                    2'b10:begin //hightrain
                        if(hightrain_seats == 0)begin
                            seatUnavailable = 1;
                            seatLeft = hightrain_seats;
                        end
                        else if (rg_hightrain[seatNumber] >= 1)begin
                            alreadyRegistered = 1;
                            seatLeft = hightrain_seats;
                        end
                        else begin
                            registered = 1;
                            rg_hightrain[seatNumber] = 1;
                            hightrain_seats = hightrain_seats - 1;
                            seatLeft = hightrain_seats;
                        end
                    end
                endcase
            end

            2'b01:begin //check in
                case(method)
                    2'b00:begin // bus
                        if(rg_bus[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = bus_seats;
                        end
                        else if(rg_bus[seatNumber] == 2)begin
                            alreadyCheckedIn = 1;
                            seatLeft = bus_seats;
                        end
                        else begin
                            checkInStatus = 1;
                            rg_bus[seatNumber] = 2;
                            seatLeft = bus_seats;
                        end
                    end

                    2'b01:begin // train
                        if(seatNumber == 6'd15)begin
                            seatUnavailable = 1;
                            seatLeft = train_seats;
                        end
                        else if(rg_train[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = train_seats;
                        end
                        else if(rg_train[seatNumber] == 2)begin
                            alreadyCheckedIn = 1;
                            seatLeft = train_seats;
                        end
                        else begin
                            checkInStatus = 1;
                            rg_train[seatNumber] = 2;
                            seatLeft = train_seats;
                        end
                    end

                    2'b11:begin // plane
                        if(seatNumber == 6'd15)begin
                            seatUnavailable = 1;
                            seatLeft = plane_seats;
                        end
                        else if(rg_plane[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = plane_seats;
                        end
                        else if(rg_plane[seatNumber] == 2)begin
                            alreadyCheckedIn = 0;
                            seatLeft = plane_seats;
                        end
                        else begin
                            checkInStatus = 1;
                            rg_plane[seatNumber] = 2;
                            seatLeft = plane_seats;
                        end
                    end

                    2'b10:begin // highspeed
                        if(rg_hightrain[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = hightrain_seats;
                        end
                        else if(rg_hightrain[seatNumber] == 2)begin
                            alreadyCheckedIn = 0;
                            seatLeft = hightrain_seats;
                        end
                        else begin
                            checkInStatus = 1;
                            rg_hightrain[seatNumber] = 2;
                            seatLeft = hightrain_seats;
                        end
                    end
                endcase
            end

            
            2'b10:begin //search
                case(method)
                    2'b00:begin // bus
                        if(rg_bus[seatNumber] >= 1) begin
                            alreadyRegistered = 1;
                            seatLeft = bus_seats;
                        end
                        else if(rg_bus[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = bus_seats;
                        end
                        else if(rg_bus[seatNumber] == 2) begin
                            alreadyCheckedIn = 1;
                            seatLeft = bus_seats;
                        end
                    end

                    2'b01:begin // train
                        if(seatNumber == 6'd15)begin
                            seatUnavailable = 1;
                            seatLeft = train_seats;
                        end
                        else if(rg_train[seatNumber] >= 1) begin
                            alreadyRegistered = 1;
                            seatLeft = train_seats;
                        end
                        else if(rg_train[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = train_seats;
                        end
                        else if(rg_train[seatNumber] == 2) begin
                            alreadyCheckedIn = 1;
                            seatLeft = train_seats;
                        end
                    end

                    2'b11:begin // plane
                        if(seatNumber == 6'd15)begin
                            seatUnavailable = 1;
                            seatLeft = plane_seats;
                        end
                        else if(rg_plane[seatNumber] >= 1) begin
                            alreadyRegistered = 1;
                            seatLeft = plane_seats;
                        end
                        else if(rg_plane[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = plane_seats;
                        end
                        else if(rg_plane[seatNumber] == 2) begin
                            alreadyCheckedIn = 1;
                            seatLeft = plane_seats;
                        end
                    end

                    2'b10:begin // highspeed
                        if(rg_hightrain[seatNumber] >= 1) begin
                            alreadyRegistered = 1;
                            seatLeft = hightrain_seats;
                        end
                        else if(rg_hightrain[seatNumber] == 0) begin
                            notRegistered = 1;
                            seatLeft = hightrain_seats;
                        end
                        else if(rg_hightrain[seatNumber] == 2) begin
                            alreadyCheckedIn = 1;
                            seatLeft = hightrain_seats;
                        end
                    end
                endcase
            end
            
        endcase
    end

endmodule

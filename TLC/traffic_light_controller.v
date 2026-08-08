//====================================================
// Traffic Light Controller (Finite State Machine)
//====================================================

module traffic_light_controller(
    input clk,
    input reset,
    output reg [2:0] highway,
    output reg [2:0] side
);

// Light Encoding
// 100 = Red
// 010 = Yellow
// 001 = Green

parameter HG_SR = 2'b00; // Highway Green, Side Red
parameter HY_SR = 2'b01; // Highway Yellow, Side Red
parameter HR_SG = 2'b10; // Highway Red, Side Green
parameter HR_SY = 2'b11; // Highway Red, Side Yellow

reg [1:0] state;

always @(posedge clk or posedge reset)
begin
    if(reset)
        state <= HG_SR;
    else
        state <= state + 1;
end

always @(*)
begin
    case(state)

        HG_SR:
        begin
            highway = 3'b001; // Green
            side    = 3'b100; // Red
        end

        HY_SR:
        begin
            highway = 3'b010; // Yellow
            side    = 3'b100; // Red
        end

        HR_SG:
        begin
            highway = 3'b100; // Red
            side    = 3'b001; // Green
        end

        HR_SY:
        begin
            highway = 3'b100; // Red
            side    = 3'b010; // Yellow
        end

    endcase
end

endmodule
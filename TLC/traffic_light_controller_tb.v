`timescale 1ns/1ps

module traffic_light_controller_tb;

reg clk;
reg reset;

wire [2:0] highway;
wire [2:0] side;

traffic_light_controller uut(
    .clk(clk),
    .reset(reset),
    .highway(highway),
    .side(side)
);

// Clock Generation
always #5 clk = ~clk;

initial
begin

    $dumpfile("traffic_light_controller.vcd");
    $dumpvars(0, traffic_light_controller_tb);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #80;

    $finish;

end

initial
begin
    $monitor("Time=%0t Highway=%b Side=%b",
              $time, highway, side);
end

endmodule
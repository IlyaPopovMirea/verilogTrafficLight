`timescale 1ps/1ps

module tb_traffic;

reg clk;
reg reset;
wire red, green, yellow;

traffic uut(
    .clk(clk),
    .reset(reset),
    .red(red),
    .green(green),
    .yellow(yellow)
);

initial clk = 0;
always #10 clk = ~clk;

initial begin
    reset = 1;
    #20;
    reset = 0;
    #100;
    reset = 1;
    #20;
    reset = 0;
    #100;
    $finish;

end

initial begin
    $dumpfile("trafficLight.vcd");
    $dumpvars(0, tb_traffic); 
end
    
endmodule
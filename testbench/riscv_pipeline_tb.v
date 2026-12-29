

`timescale 1ns/1ps

module riscv_pipeline_tb;

reg clk;
reg reset;

riscv_pipeline uut (
    .clk(clk),
    .reset(reset)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Waveform generation
initial begin
    $dumpfile("riscv_pipeline.vcd");
    $dumpvars(0, riscv_pipeline_tb);
end

// Reset and simulation
initial begin
    reset = 1;

    #20;
    reset = 0;

    #200;

    $display("RISC-V Pipeline Simulation Completed");

    $finish;
end

// Monitor
initial begin
    $monitor("Time=%0t | Clock=%b | Reset=%b",
             $time, clk, reset);
end

endmodule

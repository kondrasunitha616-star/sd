
`timescale 1ns/1ps

module tb_smart_delivery_robot;

    reg clk;
    reg reset;
    reg obstacle;
    reg delivery_start;
    reg [1:0] command;

    wire motor_left;
    wire motor_right;
    wire delivery_done;
    wire robot_stopped;

    // Instantiate the design under test
    smart_delivery_robot DUT (
        .clk(clk),
        .reset(reset),
        .obstacle(obstacle),
        .delivery_start(delivery_start),
        .command(command),
        .motor_left(motor_left),
        .motor_right(motor_right),
        .delivery_done(delivery_done),
        .robot_stopped(robot_stopped)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Monitor signals
    initial begin
        $monitor(
            "Time=%0t | Reset=%b | Command=%b | Obstacle=%b | Delivery=%b | Left=%b | Right=%b | Done=%b | Stopped=%b",
            $time,
            reset,
            command,
            obstacle,
            delivery_start,
            motor_left,
            motor_right,
            delivery_done,
            robot_stopped
        );
    end

    // Generate waveform
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_smart_delivery_robot);
    end

    // Test sequence
    initial begin

        // Initial values
        clk = 0;
        reset = 1;
        obstacle = 0;
        delivery_start = 0;
        command = 2'b00;

        // Reset
        #12;
        reset = 0;

        // Test 1: Stop
        #10;
        command = 2'b00;

        // Test 2: Forward
        #10;
        command = 2'b01;

        // Test 3: Left
        #20;
        command = 2'b10;

        // Test 4: Right
        #20;
        command = 2'b11;

        // Test 5: Obstacle
        #20;
        obstacle = 1;

        #20;
        obstacle = 0;

        // Test 6: Resume forward movement
        command = 2'b01;

        #20;

        // Test 7: Start delivery
        delivery_start = 1;

        #10;
        delivery_start = 0;

        // Return to stop
        command = 2'b00;

        #20;

        $display("------------------------------------------");
        $display("SMART DELIVERY ROBOT SIMULATION COMPLETE");
        $display("------------------------------------------");

        $finish;
    end

endmodule
`timescale 1ns/1ps

module smart_delivery_robot (
    input  wire       clk,
    input  wire       reset,
    input  wire       obstacle,
    input  wire       delivery_start,
    input  wire [1:0] command,

    output reg        motor_left,
    output reg        motor_right,
    output reg        delivery_done,
    output reg        robot_stopped
);

    // FSM states
    localparam IDLE     = 3'b000;
    localparam FORWARD  = 3'b001;
    localparam LEFT     = 3'b010;
    localparam RIGHT    = 3'b011;
    localparam STOP     = 3'b100;
    localparam DELIVERY = 3'b101;

    reg [2:0] current_state;
    reg [2:0] next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Next-state logic
    always @(*) begin

        next_state = current_state;

        case (current_state)

            IDLE: begin
                if (obstacle)
                    next_state = STOP;
                else if (delivery_start)
                    next_state = DELIVERY;
                else begin
                    case (command)
                        2'b00: next_state = STOP;
                        2'b01: next_state = FORWARD;
                        2'b10: next_state = LEFT;
                        2'b11: next_state = RIGHT;
                        default: next_state = STOP;
                    endcase
                end
            end

            FORWARD: begin
                if (obstacle)
                    next_state = STOP;
                else if (delivery_start)
                    next_state = DELIVERY;
                else begin
                    case (command)
                        2'b00: next_state = STOP;
                        2'b01: next_state = FORWARD;
                        2'b10: next_state = LEFT;
                        2'b11: next_state = RIGHT;
                        default: next_state = STOP;
                    endcase
                end
            end

            LEFT: begin
                if (obstacle)
                    next_state = STOP;
                else if (delivery_start)
                    next_state = DELIVERY;
                else begin
                    case (command)
                        2'b00: next_state = STOP;
                        2'b01: next_state = FORWARD;
                        2'b10: next_state = LEFT;
                        2'b11: next_state = RIGHT;
                        default: next_state = STOP;
                    endcase
                end
            end

            RIGHT: begin
                if (obstacle)
                    next_state = STOP;
                else if (delivery_start)
                    next_state = DELIVERY;
                else begin
                    case (command)
                        2'b00: next_state = STOP;
                        2'b01: next_state = FORWARD;
                        2'b10: next_state = LEFT;
                        2'b11: next_state = RIGHT;
                        default: next_state = STOP;
                    endcase
                end
            end

            STOP: begin
                if (obstacle)
                    next_state = STOP;
                else if (delivery_start)
                    next_state = DELIVERY;
                else begin
                    case (command)
                        2'b00: next_state = STOP;
                        2'b01: next_state = FORWARD;
                        2'b10: next_state = LEFT;
                        2'b11: next_state = RIGHT;
                        default: next_state = STOP;
                    endcase
                end
            end

            DELIVERY: begin
                // Delivery is completed for one clock cycle.
                next_state = STOP;
            end

            default: begin
                next_state = IDLE;
            end

        endcase
    end

    // Output logic
    always @(*) begin

        motor_left    = 1'b0;
        motor_right   = 1'b0;
        delivery_done = 1'b0;
        robot_stopped = 1'b0;

        case (current_state)

            IDLE: begin
                robot_stopped = 1'b1;
            end

            FORWARD: begin
                motor_left  = 1'b1;
                motor_right = 1'b1;
            end

            LEFT: begin
                motor_left  = 1'b0;
                motor_right = 1'b1;
            end

            RIGHT: begin
                motor_left  = 1'b1;
                motor_right = 1'b0;
            end

            STOP: begin
                motor_left    = 1'b0;
                motor_right   = 1'b0;
                robot_stopped = 1'b1;
            end

            DELIVERY: begin
                motor_left    = 1'b0;
                motor_right   = 1'b0;
                delivery_done = 1'b1;
                robot_stopped = 1'b1;
            end

            default: begin
                motor_left    = 1'b0;
                motor_right   = 1'b0;
                delivery_done = 1'b0;
                robot_stopped = 1'b1;
            end

        endcase
    end

endmodule
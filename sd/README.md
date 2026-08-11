# Smart Delivery Robot Using Verilog HDL

## 1. Project Overview

The Smart Delivery Robot is a digital hardware project designed using Verilog HDL.

The purpose of this project is to design a simple autonomous robot controller that can control two motors according to commands. The robot can move forward, turn left, turn right, stop, detect obstacles, and perform a delivery operation.

The complete design is verified using a Verilog testbench and can be simulated using Icarus Verilog, ModelSim, QuestaSim, or other Verilog simulation tools.

---

## 2. Objectives

The main objectives are:

* Design a Smart Delivery Robot controller using Verilog HDL.
* Control the left and right motors.
* Implement forward movement.
* Implement left and right turns.
* Implement an emergency stop.
* Detect obstacles.
* Implement a delivery operation.
* Generate a delivery-completed signal.
* Verify the design using a testbench.
* Analyze the design using simulation waveforms.

---

## 3. Features

The robot supports four basic movement commands.

| Command | Operation  |
| ------- | ---------- |
| 00      | Stop       |
| 01      | Forward    |
| 10      | Turn Left  |
| 11      | Turn Right |

Additional features:

* Obstacle detection
* Automatic emergency stop
* Delivery start
* Delivery completion indication
* FSM-based controller
* Simulation support

---

## 4. Inputs

| Signal           |  Width | Description      |
| ---------------- | -----: | ---------------- |
| `clk`            |  1 bit | System clock     |
| `reset`          |  1 bit | Reset signal     |
| `obstacle`       |  1 bit | Obstacle sensor  |
| `delivery_start` |  1 bit | Starts delivery  |
| `command`        | 2 bits | Movement command |

---

## 5. Outputs

| Signal          | Width | Description          |
| --------------- | ----: | -------------------- |
| `motor_left`    | 1 bit | Left motor control   |
| `motor_right`   | 1 bit | Right motor control  |
| `delivery_done` | 1 bit | Delivery completion  |
| `robot_stopped` | 1 bit | Robot stop indicator |

---

## 6. Working Principle

The robot controller receives commands through the `command` input.

### Stop

```text
command = 00
```

Both motors are OFF.

### Forward

```text
command = 01
```

Both motors are ON.

### Left

```text
command = 10
```

The left motor is OFF and the right motor is ON.

### Right

```text
command = 11
```

The left motor is ON and the right motor is OFF.

### Obstacle

If:

```text
obstacle = 1
```

the robot enters the STOP state regardless of its current movement command.

---

## 7. Finite State Machine

The controller uses six states:

```text
IDLE
FORWARD
LEFT
RIGHT
STOP
DELIVERY
```

### State descriptions

**IDLE**

The robot waits for an instruction.

**FORWARD**

Both motors operate and the robot moves forward.

**LEFT**

The robot turns left.

**RIGHT**

The robot turns right.

**STOP**

Both motors are switched off.

**DELIVERY**

The robot performs the delivery operation and generates the `delivery_done` signal.

---

## 8. Block Diagram

```text
              +----------------+
              | Clock / Reset  |
              +-------+--------+
                      |
                      v
              +----------------+
              | Command Input  |
              +-------+--------+
                      |
                      v
              +----------------+
              |      FSM       |
              | Robot Control  |
              +---+--------+---+
                  |        |
                  v        v
             +--------+ +--------+
             |  Left  | | Right  |
             | Motor  | | Motor  |
             +--------+ +--------+
                  ^
                  |
            +-----+------+
            |  Obstacle  |
            |   Sensor   |
            +------------+

                  |
                  v
          +---------------+
          | Delivery Done |
          +---------------+
```

---

## 9. State Transition

```text
                     +------+
                     | IDLE |
                     +--+---+
                        |
                        v
                  +-----------+
                  |  FORWARD  |
                  +-----------+
                   /         \
                  /           \
                 v             v
            +---------+    +---------+
            |  LEFT   |    |  RIGHT  |
            +---------+    +---------+
                  \          /
                   \        /
                    v      v
                    +------+
                    | STOP |
                    +------+

             Obstacle detected
                     |
                     v
                    STOP
```

---

## 10. Repository Structure

```text
smart-delivery-robot/
│
├── README.md
│
├── src/
│   └── smart_delivery_robot.v
│
├── testbench/
│   └── tb_smart_delivery_robot.v
│
├── simulation/
│   └── simulation_output.txt
│
└── docs/
    └── block_diagram.md
```

---

## 11. Simulation Tools

The design can be simulated using:

* Icarus Verilog
* GTKWave
* ModelSim
* QuestaSim

For Icarus Verilog:

```bash
iverilog -o robot_sim src/smart_delivery_robot.v testbench/tb_smart_delivery_robot.v
```

Run:

```bash
vvp robot_sim
```

For waveform generation:

```bash
gtkwave waveform.vcd
```

---

## 12. Test Cases

The following test cases are included.

| Test | Input              | Expected Result    |
| ---- | ------------------ | ------------------ |
| 1    | Reset              | Robot stopped      |
| 2    | `command=00`       | Stop               |
| 3    | `command=01`       | Forward            |
| 4    | `command=10`       | Left               |
| 5    | `command=11`       | Right              |
| 6    | `obstacle=1`       | Emergency stop     |
| 7    | Obstacle removed   | Resume movement    |
| 8    | `delivery_start=1` | Delivery operation |
| 9    | Delivery complete  | `delivery_done=1`  |

---

## 13. Expected Results

For forward movement:

```text
motor_left  = 1
motor_right = 1
```

For left turn:

```text
motor_left  = 0
motor_right = 1
```

For right turn:

```text
motor_left  = 1
motor_right = 0
```

For stop:

```text
motor_left  = 0
motor_right = 0
robot_stopped = 1
```

For delivery:

```text
delivery_done = 1
```

---

## 14. Applications

This design can be used as the basis for:

* Hospital delivery robots
* Restaurant delivery robots
* Warehouse robots
* Factory automation
* Office delivery systems
* Smart logistics systems
* Autonomous transportation systems

---

## 15. Advantages

* Simple architecture
* Easy to understand
* FSM-based design
* Easy to simulate
* Automatic obstacle stopping
* Suitable for FPGA implementation
* Easy to expand with additional sensors

---

## 16. Future Enhancements

Future versions can include:

* Ultrasonic distance sensors
* IR sensors
* Line-following
* RFID destination detection
* Bluetooth control
* Wi-Fi control
* GPS
* Battery monitoring
* LCD/OLED display
* Multiple delivery locations
* Automatic route planning
* Real motor-driver interface
* FPGA implementation

---

## 17. Conclusion

The Smart Delivery Robot demonstrates the design of a digital robotic controller using Verilog HDL.

The controller uses a finite state machine to control the robot's movement. An obstacle input provides an emergency stop function, while a delivery signal indicates completion of the delivery operation.

The design is verified using a testbench and can be analyzed through simulation waveforms.

This project provides a foundation for implementing a real Smart Delivery Robot using an FPGA, sensors, motor drivers, and embedded control hardware.

---

## 18. Author

**Smart Delivery Robot Using Verilog HDL**

Digital Hardware Design Project

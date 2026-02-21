📄 REPORT — Error Detection and Error Message Generation
🔷 1. Objective
To detect illegal write attempts to protected memory.
To generate a hardware error signal when a violation occurs.
To display an error message during simulation.
To ensure protected sprite memory remains unchanged.
🔷 2. Need for Error Detection
CHIP-8 uses a unified memory structure, so accidental writes can occur.
Even though memory is protected using LUT permissions, the system must:
Detect violations
Notify the processor/user
This improves debugging, reliability, and system safety.
🔷 3. Design Approach
The error detection logic is integrated into the memory write operation.
During every write cycle:
The incoming address is mapped to its chunk.
The LUT permission for that chunk is checked.
If the chunk is Read-Only, the write is blocked and an error is generated.
🔷 4. Error Generation Logic
Condition for error:
Write Enable = 1
AND
Chunk permission = Read-Only
Hardware implementation:
A dedicated error output signal is used.
Error is generated as a single clock pulse.
🔷 5. Working Principle
5.1 Normal Write Operation
If the chunk has Read/Write permission:
Data is written into memory.
Error signal remains LOW.
5.2 Illegal Write Operation
If the chunk has Read-Only permission:
Write operation is blocked.
Memory content remains unchanged.
Error signal becomes HIGH for one clock cycle.
🔷 6. Error Message Display in Simulation
The error signal is monitored in the testbench.
When error = 1:
An error message is printed using:
Verilog
Copy code
$display("ERROR: Write attempt to protected memory");
Purpose:
Provides clear indication of violation.
Helps in debugging and verification.
🔷 7. Simulation Methodology
Test cases used:
Test Case 1: Valid write
Write to normal memory.
Expected result:
Write successful
Error = 0
Test Case 2: Illegal write
Write to protected sprite chunk.
Expected result:
Write blocked
Error = 1
Error message displayed
Test Case 3: Data integrity check
Read from protected memory after illegal write.
Expected result:
Original data preserved
🔷 8. Simulation Results
Normal memory write completed successfully.
Illegal write attempt:
Error signal generated.
Console displayed error message.
Memory content remained unchanged.
Confirms correct operation of error detection logic.
🔷 9. Key Features
Hardware-based violation detection
One-cycle error pulse
No impact on normal memory operation
Real-time detection during write cycle
Simulation-time message display
🔷 10. Advantages
Prevents silent memory corruption
Provides immediate feedback for illegal access
Improves system debugging capability
Low hardware overhead
Scalable for larger memory systems
🔷 11. Applications
Memory protection units (MPU)
Secure embedded systems
Processor exception handling
FPGA-based system debugging
Access control in shared memory architectures
🔷 12. Conclusion
An efficient hardware error detection mechanism was implemented.
Illegal write attempts are successfully identified and blocked.
Error messages provide clear debugging information.
The system ensures complete protection of sprite memory and improves reliability.

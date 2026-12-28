
interface tmr_if;

    // ALU inputs
    logic [7:0] A;
    logic [7:0] B;
    logic [2:0] opcode;

    // Fault injection controls
    logic [2:0] fault_enable;

    logic [7:0] fault_mask1;
    logic [7:0] fault_mask2;
    logic [7:0] fault_mask3;

    // Individual ALU outputs
    logic [7:0] alu1_out;
    logic [7:0] alu2_out;
    logic [7:0] alu3_out;

    // Final TMR output
    logic [7:0] final_out;

    // Normal ALU output for comparison
    logic [7:0] normal_result;

endinterface

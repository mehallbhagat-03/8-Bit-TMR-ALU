
class transaction;

    //================================================
    // 1. ALU INPUTS
    //================================================

    rand bit [7:0] A;
    rand bit [7:0] B;

    // ALU operation selection
    rand bit [2:0] opcode;


    //================================================
    // 2. FAULT INJECTION CONTROLS
    //================================================

    rand bit [2:0] fault_enable;

    rand bit [7:0] fault_mask1;
    rand bit [7:0] fault_mask2;
    rand bit [7:0] fault_mask3;


    //================================================
    // 3. CONSTRAINTS
    //================================================

    // Allow no fault or a fault in only one ALU
    constraint valid_fault {

        fault_enable inside {
            3'b000,
            3'b001,
            3'b010,
            3'b100
        };

    }

    // Ensure fault masks are non-zero
    constraint nonzero_masks {

        fault_mask1 != 8'b00000000;
        fault_mask2 != 8'b00000000;
        fault_mask3 != 8'b00000000;

    }


    //================================================
    // 4. ACTUAL OUTPUTS OBSERVED FROM DUT
    //================================================

    bit [7:0] actual_normal;

    bit [7:0] actual_alu1;
    bit [7:0] actual_alu2;
    bit [7:0] actual_alu3;

    bit [7:0] actual_final;


    //================================================
    // 5. DISPLAY TRANSACTION DETAILS
    //================================================

    function void display();

        $display("------------------------------------");

        $display("Input A          = %0d", A);
        $display("Input B          = %0d", B);

        $display("Opcode           = %b", opcode);

        $display("Fault Enable     = %b", fault_enable);

        $display("Fault Mask 1     = %b", fault_mask1);
        $display("Fault Mask 2     = %b", fault_mask2);
        $display("Fault Mask 3     = %b", fault_mask3);

        $display("------------------------------------");

    endfunction

endclass

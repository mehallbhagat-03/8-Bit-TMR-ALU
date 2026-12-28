
class functional_coverage;

    bit [2:0] opcode;
    bit [2:0] fault_enable;

    covergroup tmr_coverage;

        opcode_cp: coverpoint opcode {
            bins all_operations[] = {[0:7]};
        }

        fault_cp: coverpoint fault_enable {
            bins no_fault = {3'b000};
            bins alu1_fault = {3'b001};
            bins alu2_fault = {3'b010};
            bins alu3_fault = {3'b100};
        }

        operation_fault_cross: cross opcode_cp, fault_cp;

    endgroup

    function new();
        tmr_coverage = new();
    endfunction

    function void sample_transaction(
        bit [2:0] op,
        bit [2:0] fault
    );

        opcode = op;
        fault_enable = fault;

        tmr_coverage.sample();

    endfunction

    function void display_coverage();

        $display("\n================================");
        $display("FUNCTIONAL COVERAGE SUMMARY");
        $display("================================");

        $display("Overall Coverage = %0.2f%%",
                 tmr_coverage.get_coverage());

        $display("================================");

    endfunction

endclass

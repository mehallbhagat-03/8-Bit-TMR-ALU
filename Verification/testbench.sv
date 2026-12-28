`include "interface.sv"
`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "coverage.sv"
`include "monitor.sv"
`include "scoreboard.sv"
`include "environment.sv"
`include "test.sv"

module testbench;

    // Interface instance
    tmr_if vif();


    // Normal ALU for comparison
    normal_alu NORMAL_ALU (

        .A(vif.A),
        .B(vif.B),
        .opcode(vif.opcode),
        .result(vif.normal_result)

    );


    // TMR ALU
    tmr_alu TMR_ALU (

        .A(vif.A),
        .B(vif.B),
        .opcode(vif.opcode),

        .fault_enable(vif.fault_enable),

        .fault_mask1(vif.fault_mask1),
        .fault_mask2(vif.fault_mask2),
        .fault_mask3(vif.fault_mask3),

        .alu1_out(vif.alu1_out),
        .alu2_out(vif.alu2_out),
        .alu3_out(vif.alu3_out),

        .final_out(vif.final_out)

    );


    // Test class instance
    test t;


    // Start simulation
    initial begin

		    // Generate waveform file
    	$dumpfile("dump.vcd");
    	$dumpvars(0, testbench);

        // Initialize interface signals
        vif.A = 8'b0;
        vif.B = 8'b0;
        vif.opcode = 3'b0;

        vif.fault_enable = 3'b0;

        vif.fault_mask1 = 8'b0;
        vif.fault_mask2 = 8'b0;
        vif.fault_mask3 = 8'b0;

        $display("\nTMR ALU SIMULATION STARTED");

        // Create test object
        t = new(vif);

        // Run test
        t.run();

        $display("\nTMR ALU SIMULATION FINISHED");

        #1;
        $finish;

    end

endmodule

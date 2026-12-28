
class test;

    // Environment instance
    environment env;

    // Constructor
    function new(virtual tmr_if vif);

        env = new(vif);

    endfunction


    // Start the test
    task run();

        $display("\n================================");
        $display("TMR ALU TEST STARTED");
        $display("================================");

        env.run();

        $display("\n================================");
        $display("TMR ALU TEST COMPLETED");
        $display("================================");

    endtask

endclass

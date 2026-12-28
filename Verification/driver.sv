
class driver;

    mailbox gen2drv;
    mailbox drv2mon;

    virtual tmr_if vif;

    // Constructor
    function new(
        mailbox gen2drv,
        mailbox drv2mon,
        virtual tmr_if vif
    );

        this.gen2drv = gen2drv;
        this.drv2mon = drv2mon;
        this.vif = vif;

    endfunction


    // Drive transactions to DUT
    task main();

        transaction trans;

        $display("DRIVER STARTED");

        // Receive all 32 transactions
        repeat (32) begin

            gen2drv.get(trans);

            // Apply inputs
            vif.A = trans.A;
            vif.B = trans.B;
            vif.opcode = trans.opcode;

            // Apply fault controls
            vif.fault_enable = trans.fault_enable;

            vif.fault_mask1 = trans.fault_mask1;
            vif.fault_mask2 = trans.fault_mask2;
            vif.fault_mask3 = trans.fault_mask3;

            // Allow combinational logic to settle
            #1;

            // Notify monitor
            drv2mon.put(trans);

        end

        $display("DRIVER COMPLETED");

    endtask

endclass

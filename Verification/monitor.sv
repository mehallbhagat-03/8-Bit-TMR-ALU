
class monitor;

    mailbox drv2mon;
    mailbox mon2scb;

    virtual tmr_if vif;

    // Functional coverage instance
    functional_coverage cov;

    // Constructor
    function new(
        mailbox drv2mon,
        mailbox mon2scb,
        virtual tmr_if vif,
        functional_coverage cov
    );

        this.drv2mon = drv2mon;
        this.mon2scb = mon2scb;
        this.vif = vif;
        this.cov = cov;

    endfunction


    // Observe DUT outputs and sample coverage
    task main();

        transaction trans;

        $display("MONITOR STARTED");

        // Observe all 32 transactions
        repeat (32) begin

            drv2mon.get(trans);

            trans.actual_normal = vif.normal_result;
            trans.actual_alu1 = vif.alu1_out;
            trans.actual_alu2 = vif.alu2_out;
            trans.actual_alu3 = vif.alu3_out;
            trans.actual_final = vif.final_out;

            // Sample functional coverage
            cov.sample_transaction(
                trans.opcode,
                trans.fault_enable
            );

            mon2scb.put(trans);

        end

        $display("MONITOR COMPLETED");

        cov.display_coverage();

    endtask

endclass

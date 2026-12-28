
class environment;

    // Mailboxes for communication
    mailbox gen2drv;
    mailbox drv2mon;
    mailbox mon2scb;

    // Verification components
    generator gen;
    driver drv;
    monitor mon;
    scoreboard scb;

    // Functional coverage object
    functional_coverage cov;

    virtual tmr_if vif;


    // Constructor
    function new(virtual tmr_if vif);

        this.vif = vif;

        // Create mailboxes
        gen2drv = new();
        drv2mon = new();
        mon2scb = new();

        // Create functional coverage object
        cov = new();

        // Create verification components
        gen = new(gen2drv);

        drv = new(
            gen2drv,
            drv2mon,
            vif
        );

        mon = new(
            drv2mon,
            mon2scb,
            vif,
            cov
        );

        scb = new(mon2scb);

    endfunction


    // Start all verification components
    task run();

        $display("\nENVIRONMENT STARTED");

        fork

            gen.main();
            drv.main();
            mon.main();
            scb.main();

        join

        $display("\nENVIRONMENT COMPLETED");

    endtask

endclass

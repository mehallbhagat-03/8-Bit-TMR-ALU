
class generator;

    // Mailbox used to send transactions to driver
    mailbox gen2drv;

    // Constructor
    function new(mailbox gen2drv);

        this.gen2drv = gen2drv;

    endfunction


    // Generate transactions
    task main();

        transaction trans;

        $display("GENERATOR STARTED");

        // Generate 32 transactions:
        // 8 ALU operations x 4 fault conditions

        for (int fault = 0; fault < 4; fault++) begin

            for (int op = 0; op < 8; op++) begin

                trans = new();

                if (!trans.randomize()) begin
                    $fatal(1, "Transaction randomization failed");
                end

                // Select ALU operation
                trans.opcode = op;

                // Select fault condition
                case (fault)

                    0: trans.fault_enable = 3'b000;
                    1: trans.fault_enable = 3'b001;
                    2: trans.fault_enable = 3'b010;
                    3: trans.fault_enable = 3'b100;

                endcase

                $display(
                    "Generating: Opcode=%0d, Fault Enable=%b",
                    op,
                    trans.fault_enable
                );

                gen2drv.put(trans);

            end

        end

        $display("GENERATOR COMPLETED");

    endtask

endclass

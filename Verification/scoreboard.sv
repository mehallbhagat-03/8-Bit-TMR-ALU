
class scoreboard;

    mailbox mon2scb;

    int pass_count;
    int error_count;

    function new(mailbox mon2scb);

        this.mon2scb = mon2scb;

        pass_count = 0;
        error_count = 0;

    endfunction


    // Calculate expected ALU output independently
    function bit [7:0] calculate_result(
        bit [7:0] A,
        bit [7:0] B,
        bit [2:0] opcode
    );

        case (opcode)

            3'b000: calculate_result = A + B;
            3'b001: calculate_result = A - B;
            3'b010: calculate_result = A & B;
            3'b011: calculate_result = A | B;
            3'b100: calculate_result = A ^ B;
            3'b101: calculate_result = ~A;
            3'b110: calculate_result = A << B;
            3'b111: calculate_result = A >> B;

            default: calculate_result = 8'b0;

        endcase

    endfunction


    // Receive and check transactions
    task main();

        transaction trans;

        bit [7:0] expected_result;
        bit [7:0] expected_alu1;
        bit [7:0] expected_alu2;
        bit [7:0] expected_alu3;

        bit transaction_pass;

        $display("\n================================");
        $display("SCOREBOARD STARTED");
        $display("================================");

        // Check all 32 transactions
        repeat (32) begin

            mon2scb.get(trans);

            transaction_pass = 1'b1;

            expected_result = calculate_result(
                trans.A,
                trans.B,
                trans.opcode
            );

            expected_alu1 = expected_result ^
                (trans.fault_enable[0] ? trans.fault_mask1 : 8'b0);

            expected_alu2 = expected_result ^
                (trans.fault_enable[1] ? trans.fault_mask2 : 8'b0);

            expected_alu3 = expected_result ^
                (trans.fault_enable[2] ? trans.fault_mask3 : 8'b0);


            // Check normal ALU
            if (trans.actual_normal !== expected_result) begin

                $error("Normal ALU output mismatch!");
                transaction_pass = 1'b0;

            end


            // Check ALU 1
            if (trans.actual_alu1 !== expected_alu1) begin

                $error("ALU 1 output mismatch!");
                transaction_pass = 1'b0;

            end


            // Check ALU 2
            if (trans.actual_alu2 !== expected_alu2) begin

                $error("ALU 2 output mismatch!");
                transaction_pass = 1'b0;

            end


            // Check ALU 3
            if (trans.actual_alu3 !== expected_alu3) begin

                $error("ALU 3 output mismatch!");
                transaction_pass = 1'b0;

            end


            // Check final TMR output
            if (trans.actual_final !== expected_result) begin

                $error("TMR output mismatch!");
                transaction_pass = 1'b0;

            end


            // Count only completely successful transactions
            if (transaction_pass) begin

                $display(
                    "PASS: Opcode=%b, A=%0d, B=%0d, Final=%0d",
                    trans.opcode,
                    trans.A,
                    trans.B,
                    trans.actual_final
                );

                pass_count++;

            end
            else begin

                error_count++;

                $display("FAIL: Transaction verification failed");

            end

        end


        // Final verification summary
        $display("\n================================");
        $display("VERIFICATION SUMMARY");
        $display("================================");

        $display("Successful transactions = %0d", pass_count);
        $display("Failed transactions     = %0d", error_count);

        if (error_count == 0 && pass_count == 32)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: VERIFICATION FAILED");

        $display("================================");

    endtask

endclass

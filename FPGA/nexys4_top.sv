`timescale 1ns / 1ps

`timescale 1ns / 1ps

module nexys4_top (
    input  logic [15:0] SW,
    input  logic BTNC,
    input  logic BTNU,
    input  logic BTND,
    output logic [15:0] LED
);

    logic [7:0] A, B;
    logic [2:0] opcode;
    logic [2:0] fault_enable;

    logic [7:0] normal_result;
    logic [7:0] alu1_out, alu2_out, alu3_out;
    logic [7:0] final_out;

    logic [7:0] display_result;

    // Board switch inputs
    assign A = SW[7:0];
    assign B = {4'b0000, SW[11:8]};
    assign opcode = SW[14:12];

    // Fault injection selection
    always_comb begin
        fault_enable = 3'b000;

        if (BTNC) begin
            case ({BTNU, BTND})
                2'b00: fault_enable = 3'b001;
                2'b10: fault_enable = 3'b010;
                2'b01: fault_enable = 3'b100;
                2'b11: fault_enable = 3'b000;
            endcase
        end
    end

    // Normal ALU
    normal_alu NORMAL (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(normal_result)
    );

    // TMR ALU
    tmr_alu TMR (
        .A(A),
        .B(B),
        .opcode(opcode),
        .fault_enable(fault_enable),

        .fault_mask1(8'h01),
        .fault_mask2(8'h02),
        .fault_mask3(8'h04),

        .alu1_out(alu1_out),
        .alu2_out(alu2_out),
        .alu3_out(alu3_out),
        .final_out(final_out)
    );

    // Select output for upper LEDs
    always_comb begin
        case ({BTNU, BTND})

            2'b00: display_result = alu1_out;
            2'b10: display_result = alu2_out;
            2'b01: display_result = alu3_out;
            2'b11: display_result = normal_result;

            default: display_result = normal_result;

        endcase
    end

    // LED mapping
    assign LED[7:0]  = final_out;
    assign LED[15:8] = display_result;

endmodule


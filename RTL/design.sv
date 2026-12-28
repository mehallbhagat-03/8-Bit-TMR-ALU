
//====================================================
// 1. BASIC 8-BIT ALU
//====================================================

module alu (
    input  logic [7:0] A,
    input  logic [7:0] B,
    input  logic [2:0] opcode,
    output logic [7:0] result
);

    always_comb begin
        case (opcode)

            3'b000: result = A + B;       // Addition
            3'b001: result = A - B;       // Subtraction
            3'b010: result = A & B;       // AND
            3'b011: result = A | B;       // OR
            3'b100: result = A ^ B;       // XOR
            3'b101: result = ~A;          // NOT
            3'b110: result = A << B;      // Left shift
            3'b111: result = A >> B;      // Right shift

            default: result = 8'b00000000;

        endcase
    end

endmodule


//====================================================
// 2. FAULT INJECTOR
//====================================================

module fault_injector (
    input  logic [7:0] data_in,
    input  logic       fault_enable,
    input  logic [7:0] fault_mask,
    output logic [7:0] data_out
);

    assign data_out = data_in ^
                      (fault_enable ? fault_mask : 8'b00000000);

endmodule


//====================================================
// 3. MAJORITY VOTER
//====================================================

module majority_voter (
    input  logic [7:0] D1,
    input  logic [7:0] D2,
    input  logic [7:0] D3,
    output logic [7:0] Y
);

    assign Y = (D1 & D2) |
               (D2 & D3) |
               (D1 & D3);

endmodule


//====================================================
// 4. NORMAL ALU (FOR COMPARISON)
//====================================================

module normal_alu (
    input  logic [7:0] A,
    input  logic [7:0] B,
    input  logic [2:0] opcode,
    output logic [7:0] result
);

    alu ALU_NORMAL (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result)
    );

endmodule


//====================================================
// 5. COMPLETE TMR ALU
//====================================================

module tmr_alu (

    input logic [7:0] A,
    input logic [7:0] B,
    input logic [2:0] opcode,

    input logic [2:0] fault_enable,

    input logic [7:0] fault_mask1,
    input logic [7:0] fault_mask2,
    input logic [7:0] fault_mask3,

    output logic [7:0] alu1_out,
    output logic [7:0] alu2_out,
    output logic [7:0] alu3_out,

    output logic [7:0] final_out
);

    logic [7:0] raw1;
    logic [7:0] raw2;
    logic [7:0] raw3;


    // Three identical ALUs

    alu ALU1 (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(raw1)
    );

    alu ALU2 (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(raw2)
    );

    alu ALU3 (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(raw3)
    );


    // Fault injection for each ALU

    fault_injector FI1 (
        .data_in(raw1),
        .fault_enable(fault_enable[0]),
        .fault_mask(fault_mask1),
        .data_out(alu1_out)
    );

    fault_injector FI2 (
        .data_in(raw2),
        .fault_enable(fault_enable[1]),
        .fault_mask(fault_mask2),
        .data_out(alu2_out)
    );

    fault_injector FI3 (
        .data_in(raw3),
        .fault_enable(fault_enable[2]),
        .fault_mask(fault_mask3),
        .data_out(alu3_out)
    );


    // Majority voter

    majority_voter VOTER (
        .D1(alu1_out),
        .D2(alu2_out),
        .D3(alu3_out),
        .Y(final_out)
    );

endmodule

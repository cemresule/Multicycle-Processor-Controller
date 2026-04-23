module aludec (
    input  logic       opb5,
    input  logic [2:0] funct3,
    input  logic       funct7b5,
    input  logic [1:0] ALUOp,
    output logic [2:0] ALUControl
);

    logic RtypeSub;
    assign RtypeSub = funct7b5 & opb5;

    always_comb begin
        case (ALUOp)
            2'b00: ALUControl = 3'b010; // lw, sw addi (Testbench 010 )
            2'b01: ALUControl = 3'b110; // beq sub (Testbench 110 )
            default: case (funct3)
                3'b000: if (RtypeSub)
                            ALUControl = 3'b110; // R-type sub (110)
                        else
                            ALUControl = 3'b010; // add, addi (010)
                3'b010:     ALUControl = 3'b111; // slt, slti (111)
                3'b110:     ALUControl = 3'b001; // or, ori (001)
                3'b111:     ALUControl = 3'b000; // and, andi (000)
                default:    ALUControl = 3'bxxx; // ???
            endcase
        endcase
    end

endmodule

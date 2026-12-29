module control_unit (
    input [6:0] opcode,
    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg mem_to_reg,
    output reg alu_src,
    output reg branch
);

always @(*) begin

    reg_write = 0;
    mem_read = 0;
    mem_write = 0;
    mem_to_reg = 0;
    alu_src = 0;
    branch = 0;

    case (opcode)

        7'b0110011: begin
            reg_write = 1;
        end

        7'b0010011: begin
            reg_write = 1;
            alu_src = 1;
        end

        7'b0000011: begin
            reg_write = 1;
            mem_read = 1;
            mem_to_reg = 1;
            alu_src = 1;
        end

        7'b0100011: begin
            mem_write = 1;
            alu_src = 1;
        end

        7'b1100011: begin
            branch = 1;
        end

        7'b0110111: begin
            reg_write = 1;
            alu_src = 1;
        end

        7'b0010111: begin
            reg_write = 1;
            alu_src = 1;
        end

        7'b1101111: begin
            reg_write = 1;
        end

        default: begin
        end

    endcase
end

endmodule
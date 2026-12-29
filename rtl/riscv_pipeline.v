
PS C:\Users\jemim\OneDrive\Desktop\Pipelined_RISC_V_Core> Get-ChildItem rtl/*.v | Select-String -Pattern 'module |input |output |endmodule'

rtl\alu.v:1:module alu (
rtl\alu.v:2:    input [31:0] operand1,
rtl\alu.v:3:    input [31:0] operand2,
rtl\alu.v:4:    input [3:0] alu_control,
rtl\alu.v:5:    output reg [31:0] result,
rtl\alu.v:6:    output zero
rtl\alu.v:26:endmodule
rtl\alu_control.v:1:module alu_control (
rtl\alu_control.v:2:    input [1:0] alu_op,
rtl\alu_control.v:3:    input [2:0] funct3,
rtl\alu_control.v:4:    input funct7_bit30,
rtl\alu_control.v:5:    output reg [3:0] alu_control
rtl\alu_control.v:31:endmodule
rtl\control_unit.v:1:module control_unit (
rtl\control_unit.v:2:    input [6:0] opcode,
rtl\control_unit.v:3:    output reg reg_write,
rtl\control_unit.v:4:    output reg mem_read,
rtl\control_unit.v:5:    output reg mem_write,
rtl\control_unit.v:6:    output reg mem_to_reg,
rtl\control_unit.v:7:    output reg alu_src,
rtl\control_unit.v:8:    output reg branch
rtl\control_unit.v:67:endmodule
rtl\data_memory.v:2:module data_memory(
rtl\data_memory.v:3:    input clk,
rtl\data_memory.v:4:    input mem_read,
rtl\data_memory.v:5:    input mem_write,
rtl\data_memory.v:6:    input [31:0] address,
rtl\data_memory.v:7:    input [31:0] write_data,
rtl\data_memory.v:8:    output [31:0] read_data
rtl\data_memory.v:27:endmodule
rtl\ex_mem.v:2:module ex_mem(
rtl\ex_mem.v:3:    input clk,
rtl\ex_mem.v:4:    input reset,
rtl\ex_mem.v:6:    input [31:0] alu_result_in,
rtl\ex_mem.v:7:    input [31:0] write_data_in,
rtl\ex_mem.v:8:    input [4:0] rd_in,
rtl\ex_mem.v:10:    input reg_write_in,
rtl\ex_mem.v:11:    input mem_read_in,
rtl\ex_mem.v:12:    input mem_write_in,
rtl\ex_mem.v:13:    input mem_to_reg_in,
rtl\ex_mem.v:15:    output reg [31:0] alu_result_out,
rtl\ex_mem.v:16:    output reg [31:0] write_data_out,
rtl\ex_mem.v:17:    output reg [4:0] rd_out,
rtl\ex_mem.v:19:    output reg reg_write_out,
rtl\ex_mem.v:20:    output reg mem_read_out,
rtl\ex_mem.v:21:    output reg mem_write_out,
rtl\ex_mem.v:22:    output reg mem_to_reg_out
rtl\ex_mem.v:51:endmodule
rtl\forwarding_unit.v:2:module forwarding_unit(
rtl\forwarding_unit.v:3:    input [4:0] id_ex_rs1,
rtl\forwarding_unit.v:4:    input [4:0] id_ex_rs2,
rtl\forwarding_unit.v:6:    input [4:0] ex_mem_rd,
rtl\forwarding_unit.v:7:    input ex_mem_reg_write,
rtl\forwarding_unit.v:9:    input [4:0] mem_wb_rd,
rtl\forwarding_unit.v:10:    input mem_wb_reg_write,
rtl\forwarding_unit.v:12:    output reg [1:0] forward_a,
rtl\forwarding_unit.v:13:    output reg [1:0] forward_b
rtl\forwarding_unit.v:51:endmodule
rtl\hazard_detection_unit.v:2:module hazard_detection_unit(
rtl\hazard_detection_unit.v:3:    input id_ex_mem_read,
rtl\hazard_detection_unit.v:4:    input [4:0] id_ex_rd,
rtl\hazard_detection_unit.v:6:    input [4:0] if_id_rs1,
rtl\hazard_detection_unit.v:7:    input [4:0] if_id_rs2,
rtl\hazard_detection_unit.v:9:    output reg pc_write,
rtl\hazard_detection_unit.v:10:    output reg if_id_write,
rtl\hazard_detection_unit.v:11:    output reg control_stall
rtl\hazard_detection_unit.v:33:endmodule
rtl\id_ex.v:2:module ID_EX(
rtl\id_ex.v:3:    input clk,
rtl\id_ex.v:4:    input reset,
rtl\id_ex.v:5:    input flush,
rtl\id_ex.v:7:    input [31:0] pc_in,
rtl\id_ex.v:8:    input [31:0] read_data1_in,
rtl\id_ex.v:9:    input [31:0] read_data2_in,
rtl\id_ex.v:10:    input [31:0] immediate_in,
rtl\id_ex.v:12:    input [4:0] rs1_in,
rtl\id_ex.v:13:    input [4:0] rs2_in,
rtl\id_ex.v:14:    input [4:0] rd_in,
rtl\id_ex.v:16:    input [6:0] opcode_in,
rtl\id_ex.v:17:    input [2:0] funct3_in,
rtl\id_ex.v:18:    input funct7_bit30_in,
rtl\id_ex.v:20:    input reg_write_in,
rtl\id_ex.v:21:    input mem_read_in,
rtl\id_ex.v:22:    input mem_write_in,
rtl\id_ex.v:23:    input mem_to_reg_in,
rtl\id_ex.v:24:    input alu_src_in,
rtl\id_ex.v:25:    input branch_in,
rtl\id_ex.v:27:    output reg [31:0] pc_out,
rtl\id_ex.v:28:    output reg [31:0] read_data1_out,
rtl\id_ex.v:29:    output reg [31:0] read_data2_out,
rtl\id_ex.v:30:    output reg [31:0] immediate_out,
rtl\id_ex.v:32:    output reg [4:0] rs1_out,
rtl\id_ex.v:33:    output reg [4:0] rs2_out,
rtl\id_ex.v:34:    output reg [4:0] rd_out,
rtl\id_ex.v:36:    output reg [6:0] opcode_out,
rtl\id_ex.v:37:    output reg [2:0] funct3_out,
rtl\id_ex.v:38:    output reg funct7_bit30_out,
rtl\id_ex.v:40:    output reg reg_write_out,
rtl\id_ex.v:41:    output reg mem_read_out,
rtl\id_ex.v:42:    output reg mem_write_out,
rtl\id_ex.v:43:    output reg mem_to_reg_out,
rtl\id_ex.v:44:    output reg alu_src_out,
rtl\id_ex.v:45:    output reg branch_out
rtl\id_ex.v:114:endmodule
rtl\if_id.v:2:module if_id(
rtl\if_id.v:3:    input clk,
rtl\if_id.v:4:    input reset,
rtl\if_id.v:5:    input stall,
rtl\if_id.v:6:    input flush,
rtl\if_id.v:7:    input [31:0] pc_in,
rtl\if_id.v:8:    input [31:0] instruction_in,
rtl\if_id.v:10:    output reg [31:0] pc_out,
rtl\if_id.v:11:    output reg [31:0] instruction_out
rtl\if_id.v:33:endmodule
rtl\immediate_generator.v:2:module immediate_generator(
rtl\immediate_generator.v:3:    input [31:0] instruction,
rtl\immediate_generator.v:4:    output reg [31:0] immediate
rtl\immediate_generator.v:49:endmodule
rtl\instruction_memory.v:2:module instruction_memory(
rtl\instruction_memory.v:3:    input [31:0] address,
rtl\instruction_memory.v:4:    output reg [31:0] instruction
rtl\instruction_memory.v:41:endmodule
rtl\mem_wb.v:2:module mem_wb(
rtl\mem_wb.v:3:    input clk,
rtl\mem_wb.v:4:    input reset,
rtl\mem_wb.v:6:    input [31:0] memory_data_in,
rtl\mem_wb.v:7:    input [31:0] alu_result_in,
rtl\mem_wb.v:8:    input [4:0] rd_in,
rtl\mem_wb.v:10:    input reg_write_in,
rtl\mem_wb.v:11:    input mem_to_reg_in,
rtl\mem_wb.v:13:    output reg [31:0] memory_data_out,
rtl\mem_wb.v:14:    output reg [31:0] alu_result_out,
rtl\mem_wb.v:15:    output reg [4:0] rd_out,
rtl\mem_wb.v:17:    output reg reg_write_out,
rtl\mem_wb.v:18:    output reg mem_to_reg_out
rtl\mem_wb.v:43:endmodule
rtl\program_counter.v:2:module program_counter(
rtl\program_counter.v:3:    input clk,
rtl\program_counter.v:4:    input reset,
rtl\program_counter.v:5:    input pc_write,
rtl\program_counter.v:6:    input [31:0] next_pc,
rtl\program_counter.v:7:    output reg [31:0] pc
rtl\program_counter.v:20:endmodule
rtl\register_file.v:2:module register_file(
rtl\register_file.v:3:    input clk,
rtl\register_file.v:4:    input reg_write,
rtl\register_file.v:5:    input [4:0] read_reg1,
rtl\register_file.v:6:    input [4:0] read_reg2,
rtl\register_file.v:7:    input [4:0] write_reg,
rtl\register_file.v:8:    input [31:0] write_data,
rtl\register_file.v:9:    output [31:0] read_data1,
rtl\register_file.v:10:    output [31:0] read_data2
rtl\register_file.v:25:endmodule
rtl\riscv_pipeline.v:3:module riscv_pipeline(
rtl\riscv_pipeline.v:4:    input clk,
rtl\riscv_pipeline.v:5:    input reset
rtl\riscv_pipeline.v:8:endmodule


PS C:\Users\jemim\OneDrive\Desktop\Pipelined_RISC_V_Core> 

module inst_data_arbiter(
    input logic [31:0] inst_addr,
    input logic stall_pc,
    input logic [31:0] mem_addr,
    input logic mem_rw_mode,
    input logic [31:0] mem_write_data,
    input logic [3:0] mem_byte_en,
    input logic ignore_curr_inst,
    input logic [31:0] from_mem_data,
    output logic [31:0] instruction_code,
    output logic [31:0] mem_read_data,
    output logic [31:0] to_mem_addr,
    output logic to_mem_rw_mode,
    output logic [31:0] to_mem_write_data,
    output logic [3:0] to_mem_byte_en
);
    assign to_mem_write_data=mem_write_data;
    assign to_mem_byte_en=mem_byte_en;
    always_comb begin
        if(ignore_curr_inst==0) begin
            mem_read_data=0;
            instruction_code=from_mem_data;
        end
        else begin
            mem_read_data=from_mem_data;
            instruction_code=0;
        end
        if(stall_pc==0) begin
            to_mem_addr=inst_addr;
            to_mem_rw_mode=1;
        end
        else begin
            to_mem_addr=mem_addr;
            to_mem_rw_mode=mem_rw_mode;
        end 
    end


`ifndef SUBMODULE_DISABLE_WAVES
    initial begin
        $dumpfile("./sim_build/inst_data_arbiter.vcd");
        $dumpvars(0, inst_data_arbiter);
    end
`endif

endmodule

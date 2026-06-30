
`ifndef FILE_INCL
    `include "processor_defines.sv"
`endif

module store(
    input logic i_clk,
    input logic i_rst,
    input logic [31:0] rs1_val,
    input logic [31:0] rs2_val,
    input logic [31:0] imm,
    input logic [2:0] store_control,
    output logic stall_pc,
    output logic ignore_curr_inst,
    output logic mem_rw_mode,
    output logic [31:0] mem_addr,
    output logic [31:0] mem_write_data,
    output logic [3:0] mem_byte_en
);
    always_comb begin
        mem_rw_mode=1;
        stall_pc=0;
        mem_byte_en='0;
        case(store_control)
            `SW: begin
                stall_pc=1;
                mem_rw_mode=0;
                mem_addr=imm+rs1_val;
                mem_write_data=rs2_val;
                mem_byte_en='d15;
            end
            `SH: begin
                stall_pc=1;
                mem_rw_mode=0;
                mem_addr=imm+rs1_val;
                if(mem_addr[1]==0) begin
                    mem_write_data={16'b0, rs2_val[15:0]};
                    mem_byte_en=4'b0011;
                end
                else if(mem_addr[1]==1) begin
                    mem_write_data={rs2_val[15:0], 16'b0};
                    mem_byte_en=4'b1100;
                end
                else begin
                    mem_write_data='0;
                    mem_byte_en=4'b0000;
                end
            end
            `SB: begin
                stall_pc=1;
                mem_rw_mode=0;
                mem_addr=imm+rs1_val;
                if(mem_addr[1:0]=='b00) begin
                    mem_write_data={24'b0, rs2_val[7:0]};
                    mem_byte_en='b0001;
                end
                else if(mem_addr[1:0]=='b01) begin
                    mem_byte_en='b0010;
                    mem_write_data={16'b0,rs2_val[7:0], 8'b0};
                end
                else if(mem_addr[1:0]=='b10) begin
                    mem_write_data={8'b0, rs2_val[7:0], 16'b0};
                    mem_byte_en='b0100;
                end
                else if(mem_addr[1:0]=='b11) begin
                    mem_write_data={rs2_val[7:0],24'b0};
                    mem_byte_en='b1000;
                end
                else begin
                    mem_write_data='0;
                    mem_byte_en='b0000;
                end
            end                 
            default: begin
                stall_pc=0;
                mem_rw_mode=1;
                mem_addr='b0;
                mem_write_data='b0;
                mem_byte_en='b0;
            end
    endcase
    end

    always_ff@(posedge i_clk or negedge i_rst) begin
        if(!i_rst) ignore_curr_inst<=0;
        else begin
            if(!mem_rw_mode) ignore_curr_inst<=1;
            else ignore_curr_inst<=0;
        end
    end

    
// Edit the code here end -----------------------------------------------------

/*
	Following section is necessary for dumping waveforms. This is needed for debug and simulations
*/

`ifndef SUBMODULE_DISABLE_WAVES
    initial begin
        $dumpfile("./sim_build/store.vcd");
        $dumpvars(0, store);
    end
`endif

endmodule


`ifndef FILE_INCL
    `include "processor_defines.sv"
`endif

module load(
    input logic i_clk,
    input logic i_rst,
    input logic [31:0] rs1_val,
    input logic [31:0] imm,
    input logic [31:0] mem_data,
    input logic [4:0] rd_in,
    input logic [2:0] load_control,
    output logic stall_pc,
    output logic ignore_curr_inst,
    output logic rd_write_control,
    output logic [4:0] rd_out,
    output logic [31:0] rd_write_val,
    output logic mem_rw_mode,
    output logic [31:0] mem_addr
);

    logic [31:0] mem_addr_prev;
    logic [2:0] load_control_prev;
// Edit the code here begin ---------------------------------------------------
    always_comb begin
        mem_addr=rs1_val+imm;
        case(load_control)
            `LW: begin
                stall_pc=1;             
            end
            `LH: begin
                stall_pc=1;
            end 
            `LB: stall_pc=1;
            `LBU: stall_pc=1;
            `LHU: stall_pc=1;
            default: begin
                stall_pc=0;
                mem_addr='0;
            end
        endcase
    end

    //always reading from memory, so this alwas remains 1
    assign mem_rw_mode=1;
    logic msb;
    always_comb begin
        case(load_control_prev)
            `LW: begin
                //rd_write_val combinational wrt mem_data
                if(rd_write_control) rd_write_val=mem_data;
                else rd_write_val='0;
            end
            `LHU: begin
                if(rd_write_control) begin
                    if(mem_addr_prev[1]==0) rd_write_val={16'b0, mem_data[15:0]};
                    else rd_write_val={16'b0, mem_data[31:16]};
                end
            end
            `LBU: begin
                if(rd_write_control) begin
                    if(mem_addr_prev[1:0]==2'b00) rd_write_val={24'b0,mem_data[7:0]};
                    else if(mem_addr_prev[1:0]==2'b01) rd_write_val={24'b0, mem_data[15:8]};
                    else if(mem_addr_prev[1:0]==2'b10) rd_write_val={24'b0, mem_data[23:16]};
                    else rd_write_val={24'b0, mem_data[31:24]};
                end
            end
            `LB: begin
                if(rd_write_control) begin
                    
                    if(mem_addr_prev[1:0]==2'b00) rd_write_val={{24{mem_data[7]}},mem_data[7:0]};
                    else if(mem_addr_prev[1:0]==2'b01) rd_write_val={{24{mem_data[15]}}, mem_data[15:8]};
                    else if(mem_addr_prev[1:0]==2'b10) rd_write_val={{24{mem_data[23]}}, mem_data[23:16]};
                    else rd_write_val={{24{mem_data[31]}}, mem_data[31:24]};
                end
            end
            `LH: begin
                if(rd_write_control) begin
                    if(mem_addr_prev[1]==0) rd_write_val={{16{mem_data[15]}}, mem_data[15:0]};
                    else rd_write_val={{16{mem_data[31]}}, mem_data[31:16]};
                end
            end
            default: begin
                rd_write_val='0;
            end
        endcase
    end
    always_ff@(posedge i_clk or negedge i_rst) begin
        if(!i_rst) begin
            ignore_curr_inst<=0;
            rd_write_control<=0;
            rd_out<=0;
            mem_addr_prev<='0;
            load_control_prev<='0;
        end
        else begin 
            if(stall_pc) begin
                ignore_curr_inst<=1;
                rd_write_control<=1;
                rd_out<=rd_in;
                mem_addr_prev<=mem_addr;
                load_control_prev<=load_control;
            end
            else begin
                ignore_curr_inst<=0;
                rd_write_control<=0;
                rd_out<='0;
                mem_addr_prev<='0;
                load_control_prev<='0;
        end 
        end
    end
    
    
// Edit the code here end -----------------------------------------------------

/*
	Following section is necessary for dumping waveforms. This is needed for debug and simulations
*/

`ifndef SUBMODULE_DISABLE_WAVES
    initial begin
        $dumpfile("./sim_build/load.vcd");
        $dumpvars(0, load);
    end
`endif

endmodule

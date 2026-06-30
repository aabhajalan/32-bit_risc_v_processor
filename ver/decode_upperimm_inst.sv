
`ifndef FILE_INCL
    `include "processor_defines.sv"
`endif

module decode_upperimm_inst(
    input logic [31:0] instruction_code,
    output logic [4:0] rd,
    output logic [31:0] imm,
    output logic [4:0] alu_control
);

// Edit the code here begin ---------------------------------------------------
    logic [6:0] opcode ;
    assign rd = instruction_code[11:7];
    assign opcode= instruction_code[6:0];
    assign imm[31:12]=instruction_code[31:12];
    assign imm[11:0]='0;
    always_comb begin
        if(opcode=='d55) alu_control=`LUI;
        else if(opcode=='d23) alu_control=`AUIPC;
        else alu_control='0;
    end
    
// Edit the code here end -----------------------------------------------------

/*
	Following section is necessary for dumping waveforms. This is needed for debug and simulations
*/

`ifndef SUBMODULE_DISABLE_WAVES
    initial begin
        $dumpfile("./sim_build/decode_upperimm_inst.vcd");
        $dumpvars(0, decode_upperimm_inst);
    end
`endif

endmodule

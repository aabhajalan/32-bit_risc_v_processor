
`ifndef FILE_INCL
    `include "processor_defines.sv"
`endif

module decode_reg_inst(
    input logic [31:7] instruction_code,
    output logic [4:0] rs1,
    output logic [4:0] rs2,
    output logic [4:0] rd,
    output logic [4:0] alu_control
);

    assign rs1=instruction_code[19:15];
    assign rs2=instruction_code[24:20];
    assign rd=instruction_code[11:7];
    logic [2:0] funct3 ;
    assign funct3 = instruction_code[14:12];
    logic [6:0] funct7 ;
    assign funct7= instruction_code[31:25];
// Edit the code here begin ---------------------------------------------------
    always_comb begin
        alu_control='0;
        if(funct3=='h0 && funct7=='h00) alu_control=`ADD;
        else if(funct3=='h0 && funct7=='h20) alu_control=`SUB;
        else if(funct3=='h4 && funct7=='h00) alu_control=`XOR;
        else if(funct3=='h6 && funct7=='h00) alu_control=`OR;
        else if(funct3=='h7 && funct7=='h00) alu_control=`AND;
        else if(funct3=='h1 && funct7=='h00) alu_control=`SLL;
        else if(funct3=='h5 && funct7=='h00) alu_control=`SRL;
        else if(funct3=='h5 && funct7=='h20) alu_control=`SRA;
        else if(funct3=='h2 && funct7=='h00) alu_control=`SLT;
        else if(funct3=='h3 && funct7=='h00) alu_control=`SLTU;
    end
// Edit the code here end -----------------------------------------------------

/*
	Following section is necessary for dumping waveforms. This is needed for debug and simulations
*/

`ifndef SUBMODULE_DISABLE_WAVES
    initial begin
        $dumpfile("./sim_build/decode_reg_inst.vcd");
        $dumpvars(0, decode_reg_inst);
    end
`endif

endmodule

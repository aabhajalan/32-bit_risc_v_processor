module cocotb_iverilog_dump();
initial begin
    $dumpfile("sim_build/jump.fst");
    $dumpvars(0, jump);
end
endmodule

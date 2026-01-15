import uvm_pkg::*;
`include "uvm_macros.svh"
import rtl_pkg::*;

`include "../interfaces/bmu_interface.sv"
`include "../pkg/bmu_pkg.sv"
import bmu_pkg::*;

module testbench;
    logic clk = 0, rst;

    always #5 clk = ~clk;

    bmu_interface vif(.clk(clk));

    Bit_Manipulation_Unit dut (
        .clk    (vif.clk),
        .rst_l  (vif.rst_l),
        .scan_mode (vif.scan_mode),
        .valid_in (vif.valid_in),
        .ap      (vif.ap),
        .csr_ren_in (vif.csr_ren_in),
        .csr_rddata_in (vif.csr_rddata_in),
        .a_in    (vif.a_in),
        .b_in    (vif.b_in),
        .result_ff (vif.result_ff),
        .error   (vif.error)
    );

    initial begin
        uvm_config_db#(virtual bmu_interface)::set(uvm_root::get(), "*", "vif", vif);
    end

    initial begin
        string sim_out;
        string vcd_path;
        if (!$value$plusargs("SIM_OUT=%s", sim_out)) sim_out = "sim";
        $display("[testbench] Using SIM_OUT=%s", sim_out);
        vcd_path = {sim_out, "/bmu_waveform.vcd"};
        $dumpfile(vcd_path);
        $dumpvars(0, testbench);
    end

    initial begin
        // run_test("bmu_random_test");
        run_test("bmu_regression_test");
        // run_test("bmu_reset_operations");
        // run_test("bmu_valid_bit");
        // run_test("bmu_csr_operations");
        // run_test("bmu_logic_operations");
        // run_test("bmu_shifting_operations");
        // run_test("bmu_zbs_operations");
        // run_test("bmu_zba_operations");
        // run_test("bmu_arithmetic_operations");
        // run_test("bmu_zbb_operations");
        // run_test("bmu_zbp_operations");
        // run_test("bmu_full_coverage_test");
    end

    // initial begin
    //     $fsdbDumpfile("debug.fsdb"); // Set the output file for waveforms
    //     $fsdbDumpvars; // Dump all variables to the waveform file
    //     $fsdbDumpvars("+mda"); // Include multidimensional array data
    //     $fsdbDumpvars("+struct"); // Include struct data
    //     $fsdbDumpvars("+all"); // Include all data for debugging
    //     $fsdbDumpon; // Turn on waveform recording
    // end
endmodule
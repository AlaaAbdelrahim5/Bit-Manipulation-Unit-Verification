interface bmu_interface (input logic clk);
    // Input and output signals
    logic               rst_l;         // Active-low synchronous reset
    logic               scan_mode;     // Scan test mode control
    logic               valid_in;      // Instruction valid flag
    rtl_alu_pkt_t       ap;            // Decoded instruction control signals
    logic               csr_ren_in;    // CSR read-enable
    logic        [31:0] csr_rddata_in; // CSR read data
    logic signed [31:0] a_in;          // Operand A
    logic signed [31:0] b_in;          // Operand B
    logic        [31:0] result_ff;     // Final computed result
    logic               error;         // Error indicator

    clocking cb_drv @(negedge clk);
        default input #1 output #0;
        output rst_l;
        output scan_mode;
        output valid_in;
        output ap;
        output csr_ren_in;
        output csr_rddata_in;
        output a_in;
        output b_in;
    endclocking

    clocking cb_mon @(posedge clk);
        default input #0 output #1;
        input rst_l;
        input scan_mode;
        input valid_in;
        input ap;
        input csr_ren_in;
        input csr_rddata_in;
        input a_in;
        input b_in;
        input result_ff;
        input error;
    endclocking

    modport drv (clocking cb_drv, input clk);
    modport mon (clocking cb_mon, input clk);
endinterface

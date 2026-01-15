class bmu_sequence_item extends uvm_sequence_item;
    // Variables
    rand logic               rst_l;         // Active-low synchronous reset
    rand logic               scan_mode;     // Scan test mode control
    rand logic               valid_in;      // Instruction valid flag
    rand rtl_alu_pkt_t       ap;            // Decoded instruction control signals
    rand logic               csr_ren_in;    // CSR read-enable
    rand logic        [31:0] csr_rddata_in; // CSR read data
    rand logic signed [31:0] a_in;          // Operand A
    rand logic signed [31:0] b_in;          // Operand B
    logic             [31:0] result_ff;     // Final computed result
    logic                    error;         // Error indicator

    `uvm_object_utils_begin(bmu_sequence_item)
        `uvm_field_int(rst_l, UVM_ALL_ON)
        `uvm_field_int(scan_mode, UVM_ALL_ON)
        `uvm_field_int(valid_in, UVM_ALL_ON)
        `uvm_field_int(ap, UVM_ALL_ON)
        `uvm_field_int(csr_ren_in, UVM_ALL_ON)
        `uvm_field_int(csr_rddata_in, UVM_ALL_ON)
        `uvm_field_int(a_in, UVM_ALL_ON)
        `uvm_field_int(b_in, UVM_ALL_ON)
        `uvm_field_int(result_ff, UVM_ALL_ON)
        `uvm_field_int(error, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "bmu_sequence_item");
        super.new(name);
    endfunction
endclass

class bmu_subscriber extends uvm_subscriber #(bmu_sequence_item);
    `uvm_component_utils(bmu_subscriber)

    bmu_sequence_item item;

    covergroup bmu_covergroup;
        rst_l_cp: coverpoint item.rst_l {
            bins reset_active = {0};
            bins reset_inactive = {1};
        }
        
        valid_in_cp: coverpoint item.valid_in {
            bins valid_low = {0};
            bins valid_high = {1};
        }
    
        csr_ren_in_cp: coverpoint item.csr_ren_in {
            bins csr_read_disabled = {0};
            bins csr_read_enabled = {1};
        }

        csr_rddata_in_cp: coverpoint item.csr_rddata_in {
            bins zero = {32'h0};
            bins positive = {[32'h1:32'h7FFFFFFF]};
            bins negative = {[32'h80000000:32'hFFFFFFFE]};
            bins all_ones = {32'hFFFFFFFF};
        }

        a_in_cp: coverpoint item.a_in {
            bins zero = {32'h0};
            bins positive = {[32'h1:32'h7FFFFFFF]};
            bins negative = {[32'h80000000:32'hFFFFFFFE]};
            bins all_ones = {32'hFFFFFFFF};
        }
        
        b_in_cp: coverpoint item.b_in {
            bins zero = {32'h0};
            bins positive = {[32'h1:32'h7FFFFFFF]};
            bins negative = {[32'h80000000:32'hFFFFFFFE]};
            bins all_ones = {32'hFFFFFFFF};
        }

        result_ff_cp: coverpoint item.result_ff {
            bins zero = {32'h0};
            bins positive = {[32'h1:32'h7FFFFFFF]};
            bins negative = {[32'h80000000:32'hFFFFFFFE]};
            bins all_ones = {32'hFFFFFFFF};
        }

        error_cp: coverpoint item.error {
            bins no_error = {0};
            bins error_detected = {1};
        }

        zbb_cp: coverpoint item.ap.zbb {
            bins zbb_inactive = {0};
            bins zbb_active = {1};
        }

        zba_cp: coverpoint item.ap.zba {
            bins zba_inactive = {0};
            bins zba_active = {1};
        }

        // ============= CSR operations coverpoints =============
        csr_write_cp: coverpoint item.ap.csr_write {
            bins csr_write_inactive = {0};
            bins csr_write_active = {1};
        }
        
        csr_imm_cp: coverpoint item.ap.csr_imm {
            bins csr_imm_inactive = {0};
            bins csr_imm_active = {1};
        }

        // ============= Logic operations coverpoints =============
        // OR operation
        lor_cp: coverpoint item.ap.lor {
            bins lor_inactive = {0};
            bins lor_active = {1};
        }
        
        // XOR operation
        lxor_cp: coverpoint item.ap.lxor {
            bins lxor_inactive = {0};
            bins lxor_active = {1};
        }

        // ============= Shifting and Masking operations coverpoints =============
        b_in_shift_amount_cp: coverpoint item.b_in[4:0] {
            bins zero_shift = {0};
            bins small_shift = {[1:10]};
            bins mid_shift = {[11:20]};
            bins large_shift = {[21:30]};
            bins max_shift = {31};
        }

        // Right Logical Shift (SRL) operation
        srl_cp: coverpoint item.ap.srl {
            bins srl_inactive = {0};
            bins srl_active = {1};
        }
        
        // Right Arithmetic Shift (SRA) operation
        sra_cp: coverpoint item.ap.sra {
            bins sra_inactive = {0};
            bins sra_active = {1};
        }
        
        // Rotate Right (ROR) operation
        ror_cp: coverpoint item.ap.ror {
            bins ror_inactive = {0};
            bins ror_active = {1};
        }

        // Bit Inverse (BINV) operation
        binv_cp: coverpoint item.ap.binv {
            bins binv_inactive = {0};
            bins binv_active = {1};
        }

        // Shift Left by 2 and Add (SH2ADD) operation
        sh2add_cp: coverpoint item.ap.sh2add {
            bins sh2add_inactive = {0};
            bins sh2add_active = {1};
        }

        // ============= Arithmetic operations coverpoints =============
        // Subtract (sub) operation
        sub_cp: coverpoint item.ap.sub {
            bins sub_inactive = {0};
            bins sub_active = {1};
        }

        // ============= Bit Manipulation operations =============
        // Set on Less Than (SLT) operation
        slt_cp: coverpoint item.ap.slt {
            bins slt_inactive = {0};
            bins slt_active = {1};
        }
        
        unsign_cp: coverpoint item.ap.unsign {
            bins signed_op = {0};
            bins unsigned_op = {1};
        }
        
        // Count Trailing Zero Bits (CTZ) operation
        ctz_cp: coverpoint item.ap.ctz {
            bins ctz_inactive = {0};
            bins ctz_active = {1};
        }

        // Count Set Bits / Population Count (CPOP) operation
        cpop_cp: coverpoint item.ap.cpop {
            bins cpop_inactive = {0};
            bins cpop_active = {1};
        }

        // Sign Extend Byte (siext_b) operation
        siext_b_cp: coverpoint item.ap.siext_b {
            bins siext_b_inactive = {0};
            bins siext_b_active = {1};
        }
        
        // MAX operation
        max_cp: coverpoint item.ap.max {
            bins max_inactive = {0};
            bins max_active = {1};
        }
        
        // PACK operation
        pack_cp: coverpoint item.ap.pack {
            bins pack_inactive = {0};
            bins pack_active = {1};
        }
        
        // Byte-Reverse Register (grev) operation
        b_in_grev_cp: coverpoint item.b_in[4:0] {
            bins byte_reverse = {24};
            bins other = {[0:23], [25:31]};
        }

        grev_cp: coverpoint item.ap.grev {
            bins grev_inactive = {0};
            bins grev_active = {1};
        }
        
        // ==================== CROSS COVERAGE ====================
        
        csr_operations_cross: cross csr_write_cp, csr_imm_cp {
            ignore_bins not_csr_write = binsof(csr_write_cp.csr_write_inactive);
        }

        or_operation_cross: cross lor_cp, zbb_cp {
            ignore_bins not_lor = binsof(lor_cp.lor_inactive);
        }

        xor_operation_cross: cross lxor_cp, zbb_cp {
            ignore_bins not_lxor = binsof(lxor_cp.lxor_inactive);
        }

        srl_operation_cross: cross srl_cp, b_in_shift_amount_cp {
            ignore_bins not_srl = binsof(srl_cp.srl_inactive);
        }

        sra_operation_cross: cross sra_cp, b_in_shift_amount_cp {
            ignore_bins not_sra = binsof(sra_cp.sra_inactive);
        }

        ror_operation_cross: cross ror_cp, b_in_shift_amount_cp {
            ignore_bins not_ror = binsof(ror_cp.ror_inactive);
        }

        binv_operation_cross: cross binv_cp, b_in_shift_amount_cp {
            ignore_bins not_binv = binsof(binv_cp.binv_inactive);
        }

        sh2add_operation_cross: cross sh2add_cp, zba_cp {
            ignore_bins not_sh2add = binsof(sh2add_cp.sh2add_inactive);
            ignore_bins zba_off = binsof(zba_cp.zba_inactive);
        }

        sub_operation_cross: cross sub_cp, zba_cp {
            ignore_bins not_sub = binsof(sub_cp.sub_inactive);
            ignore_bins zba_on = binsof(zba_cp.zba_active);
        }

        slt_operation_cross: cross slt_cp, sub_cp, unsign_cp {
            ignore_bins not_slt = binsof(slt_cp.slt_inactive);
            ignore_bins not_sub = binsof(sub_cp.sub_inactive);
        }

        max_operation_cross: cross max_cp, sub_cp {
            ignore_bins not_max = binsof(max_cp.max_inactive);
            ignore_bins not_sub = binsof(sub_cp.sub_inactive);
        }

        grev_operation_cross: cross grev_cp, b_in_grev_cp {
            ignore_bins not_grev = binsof(grev_cp.grev_inactive);
        }
    endgroup

    function new(string name = "bmu_subscriber", uvm_component parent = null);
        super.new(name, parent);
        bmu_covergroup = new();
        item = new();
    endfunction

    function void write(bmu_sequence_item t);
        this.item = t;
        bmu_covergroup.sample();
    endfunction

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        
        $display("================================================================================");
        $display("                    BMU FUNCTIONAL COVERAGE REPORT");
        $display("================================================================================");
        
        $display("--------------------------------------------------------------------------------");
        $display("COVERPOINT DETAILS:");
        $display("--------------------------------------------------------------------------------");
        
        $display("  rst_l_cp:                    %.2f%%", bmu_covergroup.rst_l_cp.get_coverage());
        $display("  valid_in_cp:                 %.2f%%", bmu_covergroup.valid_in_cp.get_coverage());
        $display("  csr_ren_in_cp:               %.2f%%", bmu_covergroup.csr_ren_in_cp.get_coverage());
        $display("  csr_rddata_in_cp:            %.2f%%", bmu_covergroup.csr_rddata_in_cp.get_coverage());
        $display("  a_in_cp:                     %.2f%%", bmu_covergroup.a_in_cp.get_coverage());
        $display("  b_in_cp:                     %.2f%%", bmu_covergroup.b_in_cp.get_coverage());
        $display("  result_ff_cp:                %.2f%%", bmu_covergroup.result_ff_cp.get_coverage());
        $display("  error_cp:                    %.2f%%", bmu_covergroup.error_cp.get_coverage());
        
        $display("  zbb_cp:                      %.2f%%", bmu_covergroup.zbb_cp.get_coverage());
        $display("  zba_cp:                      %.2f%%", bmu_covergroup.zba_cp.get_coverage());
        
        $display("  csr_write_cp:                %.2f%%", bmu_covergroup.csr_write_cp.get_coverage());
        $display("  csr_imm_cp:                  %.2f%%", bmu_covergroup.csr_imm_cp.get_coverage());
        $display("  lor_cp:                      %.2f%%", bmu_covergroup.lor_cp.get_coverage());
        $display("  lxor_cp:                     %.2f%%", bmu_covergroup.lxor_cp.get_coverage());
        $display("  b_in_shift_amount_cp:        %.2f%%", bmu_covergroup.b_in_shift_amount_cp.get_coverage());
        $display("  srl_cp:                      %.2f%%", bmu_covergroup.srl_cp.get_coverage());
        $display("  sra_cp:                      %.2f%%", bmu_covergroup.sra_cp.get_coverage());
        $display("  ror_cp:                      %.2f%%", bmu_covergroup.ror_cp.get_coverage());        
        $display("  binv_cp:                     %.2f%%", bmu_covergroup.binv_cp.get_coverage());
        $display("  sh2add_cp:                   %.2f%%", bmu_covergroup.sh2add_cp.get_coverage());        
        $display("  sub_cp:                      %.2f%%", bmu_covergroup.sub_cp.get_coverage());
        $display("  slt_cp:                      %.2f%%", bmu_covergroup.slt_cp.get_coverage());
        $display("  unsign_cp:                   %.2f%%", bmu_covergroup.unsign_cp.get_coverage());        
        $display("  ctz_cp:                      %.2f%%", bmu_covergroup.ctz_cp.get_coverage());
        $display("  cpop_cp:                     %.2f%%", bmu_covergroup.cpop_cp.get_coverage());
        $display("  siext_b_cp:                  %.2f%%", bmu_covergroup.siext_b_cp.get_coverage());
        $display("  max_cp:                      %.2f%%", bmu_covergroup.max_cp.get_coverage());
        $display("  pack_cp:                     %.2f%%", bmu_covergroup.pack_cp.get_coverage());
        $display("  b_in_grev_cp:                %.2f%%", bmu_covergroup.b_in_grev_cp.get_coverage());
        $display("  grev_cp:                     %.2f%%", bmu_covergroup.grev_cp.get_coverage());
        
        $display("--------------------------------------------------------------------------------");
        $display("CROSS COVERAGE DETAILS:");
        $display("--------------------------------------------------------------------------------");

        $display("  csr_operations_cross:        %.2f%%", bmu_covergroup.csr_operations_cross.get_coverage());
        $display("  or_operation_cross:          %.2f%%", bmu_covergroup.or_operation_cross.get_coverage());
        $display("  xor_operation_cross:         %.2f%%", bmu_covergroup.xor_operation_cross.get_coverage());
        $display("  srl_operation_cross:         %.2f%%", bmu_covergroup.srl_operation_cross.get_coverage());
        $display("  sra_operation_cross:         %.2f%%", bmu_covergroup.sra_operation_cross.get_coverage());
        $display("  sra_operation_cross:         %.2f%%", bmu_covergroup.sra_operation_cross.get_coverage());
        $display("  ror_operation_cross:         %.2f%%", bmu_covergroup.ror_operation_cross.get_coverage());
        $display("  binv_operation_cross:        %.2f%%", bmu_covergroup.binv_operation_cross.get_coverage());
        $display("  sh2add_operation_cross:      %.2f%%", bmu_covergroup.sh2add_operation_cross.get_coverage());
        $display("  sub_operation_cross:         %.2f%%", bmu_covergroup.sub_operation_cross.get_coverage());
        $display("  slt_operation_cross:         %.2f%%", bmu_covergroup.slt_operation_cross.get_coverage());
        $display("  max_operation_cross:         %.2f%%", bmu_covergroup.max_operation_cross.get_coverage());
        $display("  grev_operation_cross:        %.2f%%", bmu_covergroup.grev_operation_cross.get_coverage());

        $display("================================================================================");
        
        `uvm_info(get_type_name(), $sformatf("Coverage: %.2f%%", bmu_covergroup.get_coverage()), UVM_LOW);
    endfunction
endclass

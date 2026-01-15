class bmu_full_coverage_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_full_coverage_sequence)

    function new(string name = "bmu_full_coverage_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");
        
        // Reset sequence
        req.rst_l = 0;
        req.scan_mode = 0;
        req.valid_in = 0;
        req.ap = 0;
        req.csr_ren_in = 0;
        req.csr_rddata_in = 0;
        req.a_in = 0;
        req.b_in = 0;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Cover rst_l_cp bins ==========
        $display("Testing reset coverage");
                
        // Reset inactive
        req.rst_l = 1;
        req.valid_in = 0;
        req.ap = 0;
        req.csr_ren_in = 0;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Cover valid_in_cp bins ==========
        $display("Testing valid_in coverage");
        
        // Valid high
        req.rst_l = 1;
        req.valid_in = 1;
        req.ap = 0;
        req.csr_ren_in = 0;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Cover csr_ren_in_cp bins ==========
        $display("Testing csr_ren_in coverage");
        
        // CSR read enabled
        req.rst_l = 1;
        req.valid_in = 1;
        req.ap = 0;
        req.csr_ren_in = 1;
        req.csr_rddata_in = 32'h1234_5678;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Cover csr_rddata_in_cp bins ==========
        $display("Testing csr_rddata_in coverage");
        
        // Zero
        req.rst_l = 1;
        req.valid_in = 1;
        req.ap = 0;
        req.csr_ren_in = 1;
        req.csr_rddata_in = 32'h0;
        start_item(req);
        finish_item(req);
        #10;

        // Positive
        req.csr_rddata_in = 32'h1234_5678;
        start_item(req);
        finish_item(req);
        #10;

        // Negative
        req.csr_rddata_in = 32'h8000_0001;
        start_item(req);
        finish_item(req);
        #10;

        // All ones
        req.csr_rddata_in = 32'hFFFF_FFFF;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Cover a_in_cp and b_in_cp bins ==========
        $display("Testing a_in and b_in coverage");
        
        req.csr_ren_in = 0;
        
        // Zero
        req.a_in = 32'h0;
        req.b_in = 32'h0;
        start_item(req);
        finish_item(req);
        #10;

        // Positive
        req.a_in = 32'h0000_1234;
        req.b_in = 32'h5678_0000;
        start_item(req);
        finish_item(req);
        #10;

        // Negative
        req.a_in = 32'h8000_0001;
        req.b_in = 32'hFFFF_FFFE;
        start_item(req);
        finish_item(req);
        #10;

        // All ones
        req.a_in = 32'hFFFF_FFFF;
        req.b_in = 32'hFFFF_FFFF;
        start_item(req);
        finish_item(req);
        #10;

        // ========== CSR Operations Coverage ==========
        $display("Testing CSR operations coverage");
        
        // CSR write with imm
        req.rst_l = 1;
        req.valid_in = 1;
        req.ap = 0;
        req.ap.csr_write = 1;
        req.ap.csr_imm = 1;
        req.csr_ren_in = 0;
        req.a_in = 32'h1234;
        req.b_in = 32'h5678;
        start_item(req);
        finish_item(req);
        #10;

        // CSR write without imm
        req.ap.csr_imm = 0;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Logic Operations Coverage ==========
        $display("Testing logic operations coverage");
        
        // OR with zbb active
        req.ap = 0;
        req.ap.lor = 1;
        req.ap.zbb = 1;
        req.a_in = 32'h0F0F_0F0F;
        req.b_in = 32'hF0F0_F0F0;
        start_item(req);
        finish_item(req);
        #10;

        // OR with zbb inactive
        req.ap.zbb = 0;
        start_item(req);
        finish_item(req);
        #10;

        // XOR with zbb active
        req.ap = 0;
        req.ap.lxor = 1;
        req.ap.zbb = 1;
        req.a_in = 32'hAAAA_AAAA;
        req.b_in = 32'h5555_5555;
        start_item(req);
        finish_item(req);
        #10;

        // XOR with zbb inactive
        req.ap.zbb = 0;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Shifting Operations Coverage ==========
        $display("Testing shifting operations with all shift amounts");
        
        req.a_in = 32'hAAAA_AAAA;
        
        // SRL with different shift amounts
        // Zero shift
        req.ap = 0;
        req.ap.srl = 1;
        req.b_in = 32'h0000_0000; // shift amount = 0
        start_item(req);
        finish_item(req);
        #10;

        // Small shift
        req.b_in = 32'h0000_0005; // shift amount = 5
        start_item(req);
        finish_item(req);
        #10;

        // Mid shift
        req.b_in = 32'h0000_000F; // shift amount = 15
        start_item(req);
        finish_item(req);
        #10;

        // Large shift
        req.b_in = 32'h0000_0019; // shift amount = 25
        start_item(req);
        finish_item(req);
        #10;

        // Max shift
        req.b_in = 32'h0000_001F; // shift amount = 31
        start_item(req);
        finish_item(req);
        #10;

        // SRA with different shift amounts
        req.ap = 0;
        req.ap.sra = 1;
        
        req.b_in = 32'h0000_0000; // shift amount = 0
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_0007; // shift amount = 7
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_0010; // shift amount = 16
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_001A; // shift amount = 26
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_001F; // shift amount = 31
        start_item(req);
        finish_item(req);
        #10;

        // ROR with different shift amounts
        req.ap = 0;
        req.ap.ror = 1;
        
        req.b_in = 32'h0000_0000; // shift amount = 0
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_0003; // shift amount = 3
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_0014; // shift amount = 20
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_001E; // shift amount = 30
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_001F; // shift amount = 31
        start_item(req);
        finish_item(req);
        #10;

        // BINV with different bit positions
        req.ap = 0;
        req.ap.binv = 1;
        
        req.b_in = 32'h0000_0000; // bit position = 0
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_0008; // bit position = 8
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_0011; // bit position = 17
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_001C; // bit position = 28
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_001F; // bit position = 31
        start_item(req);
        finish_item(req);
        #10;

        // ========== SH2ADD Operation Coverage ==========
        $display("Testing SH2ADD operation coverage");
        
        // SH2ADD with zba active
        req.ap = 0;
        req.ap.sh2add = 1;
        req.ap.zba = 1;
        req.a_in = 32'h0000_1234;
        req.b_in = 32'h0000_5678;
        start_item(req);
        finish_item(req);
        #10;

        // ========== Arithmetic SUB Operations Coverage ==========
        $display("Testing SUB operations coverage");
        
        // SUB with zba inactive
        req.ap = 0;
        req.ap.sub = 1;
        req.ap.zba = 0;
        req.a_in = 32'h0000_5678;
        req.b_in = 32'h0000_1234;
        start_item(req);
        finish_item(req);
        #10;

        // ========== SLT Operations Coverage ==========
        $display("Testing SLT operations coverage");
        
        // SLT signed operation
        req.ap = 0;
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        req.a_in = 32'h8000_0000;
        req.b_in = 32'h0000_0001;
        start_item(req);
        finish_item(req);
        #10;

        // SLT unsigned operation
        req.ap.unsign = 1;
        req.a_in = 32'h0000_0001;
        req.b_in = 32'h8000_0000;
        start_item(req);
        finish_item(req);
        #10;

        // ========== CTZ Operations Coverage ==========
        $display("Testing CTZ operations coverage");
        
        req.ap = 0;
        req.ap.ctz = 1;
        req.b_in = 32'h0000_0008;
        start_item(req);
        finish_item(req);
        #10;

        // ========== CPOP Operations Coverage ==========
        $display("Testing CPOP operations coverage");
        
        req.ap = 0;
        req.ap.cpop = 1;
        req.b_in = 32'h0F0F_0F0F;
        start_item(req);
        finish_item(req);
        #10;

        // ========== SIEXT_B Operations Coverage ==========
        $display("Testing SIEXT_B operations coverage");
        
        req.ap = 0;
        req.ap.siext_b = 1;
        req.b_in = 32'h0000_007F;
        start_item(req);
        finish_item(req);
        #10;

        req.b_in = 32'h0000_00FF;
        start_item(req);
        finish_item(req);
        #10;

        // ========== MAX Operations Coverage ==========
        $display("Testing MAX operations coverage");
        
        req.ap = 0;
        req.ap.max = 1;
        req.ap.sub = 1;
        req.a_in = 32'h0000_1234;
        req.b_in = 32'h0000_5678;
        start_item(req);
        finish_item(req);
        #10;

        // ========== PACK Operations Coverage ==========
        $display("Testing PACK operations coverage");
        
        req.ap = 0;
        req.ap.pack = 1;
        req.a_in = 32'hFFFF_1234;
        req.b_in = 32'hFFFF_5678;
        start_item(req);
        finish_item(req);
        #10;

        // ========== GREV Operations Coverage ==========
        $display("Testing GREV operations coverage");
        
        req.ap = 0;
        req.ap.grev = 1;
        req.a_in = 32'h1234_5678;
        
        // Byte reverse
        req.b_in = 32'h0000_0018; // 24
        start_item(req);
        finish_item(req);
        #10;

        // Invalid byte reverse
        req.b_in = 32'h0000_0000; // 0
        start_item(req);
        finish_item(req);
        #10;

        // ========== Error Coverage ==========
        $display("Testing error coverage");
        
        req.ap = 0;
        req.ap.csr_write = 1;
        req.csr_ren_in = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass
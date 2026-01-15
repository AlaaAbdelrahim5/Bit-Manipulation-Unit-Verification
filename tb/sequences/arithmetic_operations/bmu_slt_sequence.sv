class bmu_slt_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_slt_sequence)

    function new(string name = "bmu_slt_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: Signed SLT with SUB (a_in > b_in && a_in >= 0 && b_in >= 0)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in > b_in;
            a_in >= 0;
            b_in >= 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("2: Signed SLT with SUB (a_in > b_in && a_in >= 0 && b_in <= 0)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in > b_in;
            a_in >= 0;
            b_in <= 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("3: Signed SLT with SUB (a_in > b_in && a_in <= 0 && b_in <= 0)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in > b_in;
            a_in <= 0;
            b_in <= 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("4: Signed SLT with SUB (a_in < b_in && a_in >= 0 && b_in >= 0)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in < b_in;
            a_in >= 0;
            b_in >= 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("5: Signed SLT with SUB (a_in < b_in && a_in <= 0 && b_in >= 0)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in < b_in;
            a_in <= 0;
            b_in >= 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("6: Signed SLT with SUB (a_in < b_in && a_in <= 0 && b_in <= 0)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in < b_in;
            a_in <= 0;
            b_in <= 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("7: Signed SLT with SUB (a_in = b_in)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in == b_in;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("8: Unsigned SLT with SUB (a_in > b_in && a_in >= 0 && b_in >= 0)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in > b_in;
            a_in >= 0;
            b_in >= 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("9: Unsigned SLT with SUB (a_in > b_in)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in > b_in;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("10: Unsigned SLT with SUB (a_in > b_in - large values)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in > b_in;
            a_in[31] == 1;  // Large unsigned value (MSB set)
            b_in[31] == 1;  // Large unsigned value (MSB set)
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("11: Unsigned SLT with SUB (a_in < b_in - both small values)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in < b_in;
            a_in[31] == 0;  // Small unsigned value (MSB clear)
            b_in[31] == 0;  // Small unsigned value (MSB clear)
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("12: Unsigned SLT with SUB (a_in < b_in - small vs large)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in[31] == 0;  // Small unsigned value (MSB clear)
            b_in[31] == 1;  // Large unsigned value (MSB set) - always > a_in
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("13: Unsigned SLT with SUB (a_in < b_in - both large values)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in < b_in;
            a_in[31] == 1;  // Large unsigned value (MSB set)
            b_in[31] == 1;  // Large unsigned value (MSB set)
            b_in[30:28] > a_in[30:28];  // Help solver by constraining upper bits
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("14: Unsigned SLT with SUB (a_in = b_in)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in == b_in;
        };
        req.ap.slt = 1;
        req.ap.sub = 1;
        req.ap.unsign = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("15: SLT with no SUB");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
        };
        req.ap.slt = 1;
        req.ap.sub = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("16: SLT with other bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 0;
        };
        req.ap.slt = 1;
        start_item(req);
        finish_item(req);
        #10;
        
        $display("17: SLT with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        req.ap.slt = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

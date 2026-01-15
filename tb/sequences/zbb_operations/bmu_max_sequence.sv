class bmu_max_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_max_sequence)

    function new(string name = "bmu_max_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: MAX with SUB (a_in > b_in && a_in >= 0 && b_in >= 0)");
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
        req.ap.max = 1;
        req.ap.sub = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("2: MAX with SUB (a_in > b_in && a_in >= 0 && b_in <= 0)");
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
        req.ap.max = 1;
        req.ap.sub = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("3: MAX with SUB (a_in > b_in && a_in <= 0 && b_in <= 0)");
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
        req.ap.max = 1;
        req.ap.sub = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("4: MAX with SUB (a_in < b_in && a_in >= 0 && b_in >= 0)");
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
        req.ap.max = 1;
        req.ap.sub = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("5: MAX with SUB (a_in < b_in && a_in <= 0 && b_in >= 0)");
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
        req.ap.max = 1;
        req.ap.sub = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("6: MAX with SUB (a_in < b_in && a_in <= 0 && b_in <= 0)");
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
        req.ap.max = 1;
        req.ap.sub = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("7: MAX with SUB (a_in = b_in)");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            a_in == b_in;
        };
        req.ap.max = 1;
        req.ap.sub = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("8: MAX with no SUB");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
        };
        req.ap.max = 1;
        req.ap.sub = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("9: MAX with other bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 0;
        };
        req.ap.max = 1;
        start_item(req);
        finish_item(req);
        #10;
        
        $display("10: MAX with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        req.ap.max = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

class bmu_ctz_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_ctz_sequence)

    function new(string name = "bmu_ctz_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: Valid CTZ with b_in = 0");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            b_in == 32'h0;
        };
        req.ap.ctz = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("2: Valid CTZ with b_in != 0");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            csr_rddata_in == 32'hABCD_1234;
            b_in != 32'h0;
        };
        req.ap.ctz = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("3: CTZ with other bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 0;
        };
        req.ap.ctz = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("4: CTZ with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        req.ap.ctz = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

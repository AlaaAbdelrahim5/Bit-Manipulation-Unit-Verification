class bmu_grev_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_grev_sequence)

    function new(string name = "bmu_grev_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: Valid GREV with b_in = 24");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            b_in[4:0] == 5'd24;
        };
        req.ap.grev = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("2: GREV with b_in != 24");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            b_in[4:0] != 5'd24;
        };
        req.ap.grev = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("3: GREV with other bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 0;
        };
        req.ap.grev = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("4: GREV with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        req.ap.grev = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

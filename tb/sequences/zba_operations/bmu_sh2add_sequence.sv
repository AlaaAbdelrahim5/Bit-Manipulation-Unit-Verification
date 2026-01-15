class bmu_sh2add_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_sh2add_sequence)

    function new(string name = "bmu_sh2add_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: SH2ADD with Zba");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
        };
        req.ap.sh2add = 1;
        req.ap.zba = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("2: SH2ADD with no Zba");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
        };
        req.ap.sh2add = 1;
        req.ap.zba = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("3: SH2ADD with other bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 0;
        };
        req.ap.sh2add = 1;
        start_item(req);
        finish_item(req);
        #10;
        
        $display("4: SH2ADD with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        req.ap.sh2add = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

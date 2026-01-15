class bmu_csr_write_data extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_csr_write_data)

    function new(string name = "bmu_csr_write_data");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: Valid write with imm");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
        };
        req.ap.csr_write = 1;
        req.ap.csr_imm = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("2: Valid write with no imm");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
        };
        req.ap.csr_write = 1;
        req.ap.csr_imm = 0;
        start_item(req);
        finish_item(req);
        #10;

        $display("3: CSR write with other bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 0;
        };
        req.ap.csr_write = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("4: CSR write with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        req.ap.csr_write = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

class bmu_ror_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_ror_sequence)

    function new(string name = "bmu_ror_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: Valid ROR");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            csr_rddata_in == 0;
        };
        req.ap.ror = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("2: ROR with other bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 0;
            csr_rddata_in == 0;
        };
        req.ap.ror = 1;
        start_item(req);
        finish_item(req);
        #10;
        
        $display("3: ROR with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        req.ap.ror = 1;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

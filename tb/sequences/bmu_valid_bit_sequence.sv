class bmu_valid_bit_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_valid_bit_sequence)

    function new(string name = "bmu_valid_bit_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: No validation with no active signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 0;
            ap == 0;
            csr_ren_in == 0;
        };
        start_item(req);
        finish_item(req);
        #10;

        $display("2: No validation with active bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 0;
            ap != 0;
            csr_ren_in == 0;
        };
        req.ap.csr_write = 1;
        req.ap.csr_imm = 1;
        start_item(req);
        finish_item(req);
        #10;

        $display("3: No validation with active CSR read enable");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 0;
            ap == 0;
            csr_ren_in == 1;
        };
        start_item(req);
        finish_item(req);
        #10;

        $display("4: No validation with active CSR read enable and bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 0;
            ap != 0;
            csr_ren_in == 1;
        };
        start_item(req);
        finish_item(req);
        #10;

        $display("5: Validation with no active signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 0;
            csr_rddata_in == 32'hABCD_1234;
            a_in == 32'h1234_5678;
            b_in == 32'hDEAD_BEEF;
        };
        start_item(req);
        finish_item(req);
        #10;

        $display("6: Active CSR read enable and bit manipulation signals");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap != 0;
            csr_ren_in == 1;
            csr_rddata_in == 32'hABCD_1234;
            a_in == 32'h1234_5678;
            b_in == 32'hDEAD_BEEF;
        };
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

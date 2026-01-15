class bmu_csr_read_data extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_csr_read_data)

    function new(string name = "bmu_csr_read_data");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");

        $display("1: Valid read operation");
        req.randomize() with {
            rst_l == 1;
            scan_mode == 0;
            valid_in == 1;
            ap == 0;
            csr_ren_in == 1;
        };
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

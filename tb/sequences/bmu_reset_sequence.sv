class bmu_reset_sequence extends uvm_sequence #(bmu_sequence_item);
    `uvm_object_utils(bmu_reset_sequence)

    function new(string name = "bmu_reset_sequence");
        super.new(name);
    endfunction

    task body();
        bmu_sequence_item req = bmu_sequence_item::type_id::create("req");
        
        req.rst_l = 0;
        start_item(req);
        finish_item(req);
        #10;
    endtask
endclass

class bmu_driver extends uvm_driver #(bmu_sequence_item);
    `uvm_component_utils(bmu_driver)

    virtual bmu_interface vif;
    bmu_sequence_item item;

    function new(string name = "bmu_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual bmu_interface)::get(this, "", "vif", vif))
            `uvm_fatal(get_type_name(), "Virtual interface not found")
    endfunction

    task run_phase(uvm_phase phase);
        forever begin
            item = bmu_sequence_item::type_id::create("item");
            seq_item_port.get_next_item(item);

            @(vif.cb_drv);
            vif.cb_drv.rst_l         <= item.rst_l;
            vif.cb_drv.scan_mode     <= item.scan_mode;
            vif.cb_drv.valid_in      <= item.valid_in;
            vif.cb_drv.ap            <= item.ap;
            vif.cb_drv.csr_ren_in    <= item.csr_ren_in;
            vif.cb_drv.csr_rddata_in <= item.csr_rddata_in;
            vif.cb_drv.a_in          <= item.a_in;
            vif.cb_drv.b_in          <= item.b_in;

            `uvm_info(get_type_name(), $sformatf("Driver: Signals driven to DUT are rst_l=%0b, scan_mode=%0b, valid_in=%0b, ap=%p, csr_ren_in=%0b, csr_rddata_in=%0h, a_in=%0d, b_in=%0d",
                item.rst_l, item.scan_mode, item.valid_in, item.ap, item.csr_ren_in, item.csr_rddata_in, item.a_in, item.b_in), UVM_HIGH)

            seq_item_port.item_done();
        end
    endtask
endclass

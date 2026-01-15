class bmu_zbs_operations extends uvm_test;
    `uvm_component_utils(bmu_zbs_operations)

    bmu_environment env;

    bmu_binv_sequence binv_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        binv_seq = bmu_binv_sequence::type_id::create("binv_seq");

        phase.raise_objection(this);
        binv_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

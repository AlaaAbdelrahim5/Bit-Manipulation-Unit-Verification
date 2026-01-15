class bmu_zba_operations extends uvm_test;
    `uvm_component_utils(bmu_zba_operations)

    bmu_environment env;

    bmu_sh2add_sequence sh2add_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        sh2add_seq = bmu_sh2add_sequence::type_id::create("sh2add_seq");

        phase.raise_objection(this);
        sh2add_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

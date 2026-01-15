class bmu_reset_operations extends uvm_test;
    `uvm_component_utils(bmu_reset_operations)

    bmu_environment env;

    bmu_reset_sequence reset_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        reset_seq = bmu_reset_sequence::type_id::create("reset_seq");

        phase.raise_objection(this);
        reset_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

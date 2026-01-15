class bmu_zbb_operations extends uvm_test;
    `uvm_component_utils(bmu_zbb_operations)

    bmu_environment env;

    bmu_ctz_sequence ctz_seq;
    bmu_cpop_sequence cpop_seq;
    bmu_siext_b_sequence siext_b_seq;
    bmu_max_sequence max_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        ctz_seq = bmu_ctz_sequence::type_id::create("ctz_seq");
        cpop_seq = bmu_cpop_sequence::type_id::create("cpop_seq");
        siext_b_seq = bmu_siext_b_sequence::type_id::create("siext_b_seq");
        max_seq = bmu_max_sequence::type_id::create("max_seq");

        phase.raise_objection(this);
        ctz_seq.start(env.agent.sequencer);
        cpop_seq.start(env.agent.sequencer);
        siext_b_seq.start(env.agent.sequencer);
        max_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

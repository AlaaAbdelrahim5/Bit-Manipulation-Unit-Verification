class bmu_zbp_operations extends uvm_test;
    `uvm_component_utils(bmu_zbp_operations)

    bmu_environment env;

    bmu_pack_sequence pack_seq;
    bmu_grev_sequence grev_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        pack_seq = bmu_pack_sequence::type_id::create("pack_seq");
        grev_seq = bmu_grev_sequence::type_id::create("grev_seq");

        phase.raise_objection(this);
        pack_seq.start(env.agent.sequencer);
        grev_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

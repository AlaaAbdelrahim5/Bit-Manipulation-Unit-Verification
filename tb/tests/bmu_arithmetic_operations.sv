class bmu_arithmetic_operations extends uvm_test;
    `uvm_component_utils(bmu_arithmetic_operations)

    bmu_environment env;

    bmu_sub_sequence sub_seq;
    bmu_slt_sequence slt_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        sub_seq = bmu_sub_sequence::type_id::create("sub_seq");
        slt_seq = bmu_slt_sequence::type_id::create("slt_seq");

        phase.raise_objection(this);
        sub_seq.start(env.agent.sequencer);
        slt_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

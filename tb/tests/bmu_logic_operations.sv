class bmu_logic_operations extends uvm_test;
    `uvm_component_utils(bmu_logic_operations)

    bmu_environment env;
    
    bmu_or_sequence or_seq;
    bmu_xor_sequence xor_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        or_seq = bmu_or_sequence::type_id::create("or_seq");
        xor_seq = bmu_xor_sequence::type_id::create("xor_seq");

        phase.raise_objection(this);
        or_seq.start(env.agent.sequencer);
        xor_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

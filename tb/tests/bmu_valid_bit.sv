class bmu_valid_bit extends uvm_test;
    `uvm_component_utils(bmu_valid_bit)

    bmu_environment env;
    
    bmu_valid_bit_sequence seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        seq = bmu_valid_bit_sequence::type_id::create("seq");

        phase.raise_objection(this);
        seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

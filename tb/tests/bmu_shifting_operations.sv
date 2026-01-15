class bmu_shifting_operations extends uvm_test;
    `uvm_component_utils(bmu_shifting_operations)

    bmu_environment env;
    
    bmu_srl_sequence srl_seq;
    bmu_sra_sequence sra_seq;
    bmu_ror_sequence ror_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        srl_seq = bmu_srl_sequence::type_id::create("srl_seq");
        sra_seq = bmu_sra_sequence::type_id::create("sra_seq");
        ror_seq = bmu_ror_sequence::type_id::create("ror_seq");

        phase.raise_objection(this);
        srl_seq.start(env.agent.sequencer);
        sra_seq.start(env.agent.sequencer);
        ror_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

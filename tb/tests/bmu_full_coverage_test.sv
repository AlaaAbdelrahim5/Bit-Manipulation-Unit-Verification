class bmu_full_coverage_test extends uvm_test;
    `uvm_component_utils(bmu_full_coverage_test)

    bmu_environment env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        bmu_full_coverage_sequence seq;
        seq = bmu_full_coverage_sequence::type_id::create("seq");

        phase.raise_objection(this);
        seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass


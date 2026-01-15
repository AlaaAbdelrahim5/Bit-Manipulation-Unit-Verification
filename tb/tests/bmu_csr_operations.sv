class bmu_csr_operations extends uvm_test;
    `uvm_component_utils(bmu_csr_operations)

    bmu_environment env;

    bmu_csr_write_data write_seq;
    bmu_csr_read_data read_seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = bmu_environment::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        write_seq = bmu_csr_write_data::type_id::create("write_seq");
        read_seq = bmu_csr_read_data::type_id::create("read_seq");

        phase.raise_objection(this);
        write_seq.start(env.agent.sequencer);
        read_seq.start(env.agent.sequencer);
        phase.drop_objection(this);
    endtask
endclass

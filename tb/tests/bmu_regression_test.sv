class bmu_regression_test extends uvm_test;
	`uvm_component_utils(bmu_regression_test)

	bmu_environment env;

	bmu_reset_sequence reset_seq;
	bmu_valid_bit_sequence valid_bit_seq;
	bmu_csr_write_data write_seq;
	bmu_csr_read_data read_seq;
	bmu_or_sequence or_seq;
	bmu_xor_sequence xor_seq;
	bmu_srl_sequence srl_seq;
	bmu_sra_sequence sra_seq;
	bmu_ror_sequence ror_seq;
	bmu_binv_sequence binv_seq;
	bmu_sh2add_sequence sh2add_seq;
	bmu_sub_sequence sub_seq;
	bmu_slt_sequence slt_seq;
	bmu_ctz_sequence ctz_seq;
	bmu_cpop_sequence cpop_seq;
	bmu_siext_b_sequence siext_b_seq;
	bmu_max_sequence max_seq;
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
		reset_seq = bmu_reset_sequence::type_id::create("reset_seq");
		valid_bit_seq = bmu_valid_bit_sequence::type_id::create("valid_bit_seq");
		write_seq = bmu_csr_write_data::type_id::create("write_seq");
		read_seq = bmu_csr_read_data::type_id::create("read_seq");
		or_seq = bmu_or_sequence::type_id::create("or_seq");
		xor_seq = bmu_xor_sequence::type_id::create("xor_seq");
		srl_seq = bmu_srl_sequence::type_id::create("srl_seq");
		sra_seq = bmu_sra_sequence::type_id::create("sra_seq");
		ror_seq = bmu_ror_sequence::type_id::create("ror_seq");
		binv_seq = bmu_binv_sequence::type_id::create("binv_seq");
		sh2add_seq = bmu_sh2add_sequence::type_id::create("sh2add_seq");
		sub_seq = bmu_sub_sequence::type_id::create("sub_seq");
		slt_seq = bmu_slt_sequence::type_id::create("slt_seq");
		ctz_seq = bmu_ctz_sequence::type_id::create("ctz_seq");
		cpop_seq = bmu_cpop_sequence::type_id::create("cpop_seq");
		siext_b_seq = bmu_siext_b_sequence::type_id::create("siext_b_seq");
		max_seq = bmu_max_sequence::type_id::create("max_seq");
		pack_seq = bmu_pack_sequence::type_id::create("pack_seq");
		grev_seq = bmu_grev_sequence::type_id::create("grev_seq");

		phase.raise_objection(this);
		reset_seq.start(env.agent.sequencer);
		valid_bit_seq.start(env.agent.sequencer);
		write_seq.start(env.agent.sequencer);
		read_seq.start(env.agent.sequencer);
		or_seq.start(env.agent.sequencer);
		xor_seq.start(env.agent.sequencer);
		srl_seq.start(env.agent.sequencer);
		sra_seq.start(env.agent.sequencer);
		ror_seq.start(env.agent.sequencer);
		binv_seq.start(env.agent.sequencer);
		sh2add_seq.start(env.agent.sequencer);
		sub_seq.start(env.agent.sequencer);
		slt_seq.start(env.agent.sequencer);
		ctz_seq.start(env.agent.sequencer);
		cpop_seq.start(env.agent.sequencer);
		siext_b_seq.start(env.agent.sequencer);
		max_seq.start(env.agent.sequencer);
		pack_seq.start(env.agent.sequencer);
		grev_seq.start(env.agent.sequencer);
		phase.drop_objection(this);
	endtask
endclass

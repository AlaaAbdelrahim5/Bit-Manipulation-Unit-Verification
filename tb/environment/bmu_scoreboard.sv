class bmu_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(bmu_scoreboard)

    uvm_analysis_imp #(bmu_sequence_item, bmu_scoreboard) exp;
    bmu_sequence_item pkt_q[$];
    bmu_sequence_item ref_pkt;

    function new(string name = "bmu_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        ref_pkt = bmu_sequence_item::type_id::create("ref_pkt");
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        exp = new("exp", this);
    endfunction

    task run_phase(uvm_phase phase);
        bmu_sequence_item dut_pkt;

        forever begin
            wait(pkt_q.size() > 0);
            dut_pkt = pkt_q.pop_front();

            ref_pkt.rst_l = dut_pkt.rst_l;
            ref_pkt.scan_mode = dut_pkt.scan_mode;
            ref_pkt.valid_in = dut_pkt.valid_in;
            ref_pkt.ap = dut_pkt.ap;
            ref_pkt.csr_ren_in = dut_pkt.csr_ren_in;
            ref_pkt.csr_rddata_in = dut_pkt.csr_rddata_in;
            ref_pkt.a_in = dut_pkt.a_in;
            ref_pkt.b_in = dut_pkt.b_in;

            bmu_ref(ref_pkt);

            assert(is_equal(dut_pkt, ref_pkt))
                `uvm_info("pass", "", UVM_LOW)
            else
                `uvm_error("fail", "");

            $display("DUT Packet:");
            $display(dut_pkt.sprint());
            $display("Reference Packet:");
            $display(ref_pkt.sprint());
        end
    endtask

    function void write(bmu_sequence_item req);
        pkt_q.push_back(req);
    endfunction

    function bit is_equal(bmu_sequence_item dut_pkt, bmu_sequence_item ref_pkt);
        if (dut_pkt.rst_l === ref_pkt.rst_l &&
            dut_pkt.scan_mode === ref_pkt.scan_mode &&
            dut_pkt.valid_in === ref_pkt.valid_in &&
            dut_pkt.ap === ref_pkt.ap &&
            dut_pkt.csr_ren_in === ref_pkt.csr_ren_in &&
            dut_pkt.csr_rddata_in === ref_pkt.csr_rddata_in &&
            dut_pkt.a_in === ref_pkt.a_in &&
            dut_pkt.b_in === ref_pkt.b_in &&
            dut_pkt.result_ff === ref_pkt.result_ff &&
            dut_pkt.error === ref_pkt.error
            ) return 1;
        return 0;
    endfunction

    static task bmu_ref(bmu_sequence_item ref_pkt);
        rtl_alu_pkt_t tmp_ap;
        logic flag;
        integer i;
        begin
            flag = 0;
            if (!ref_pkt.rst_l) begin
                ref_pkt.result_ff = 0;
                ref_pkt.error = 0;
            end
            else begin
                if (ref_pkt.csr_ren_in && ref_pkt.ap) begin
                    ref_pkt.result_ff = 0;
                    ref_pkt.error = 1;
                end
                else if(ref_pkt.valid_in) begin

                    if (ref_pkt.ap.lor) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.lor = 0;
                        tmp_ap.zbb = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            if (!ref_pkt.ap.zbb) begin
                                ref_pkt.result_ff = ref_pkt.a_in | ref_pkt.b_in;
                            end
                            else begin
                                ref_pkt.result_ff = ref_pkt.a_in | ~ref_pkt.b_in;
                            end
                        end
                    end
                    if (ref_pkt.ap.lxor) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.lxor = 0;
                        tmp_ap.zbb = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            if (!ref_pkt.ap.zbb) begin
                                ref_pkt.result_ff = ref_pkt.a_in ^ ref_pkt.b_in;
                            end
                            else begin
                                ref_pkt.result_ff = ref_pkt.a_in ^ ~ref_pkt.b_in;
                            end
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.srl) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.srl = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = ref_pkt.a_in >> ref_pkt.b_in[4:0];
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.sra) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.sra = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = ref_pkt.a_in >>> ref_pkt.b_in[4:0];
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.ror) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.ror = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = (ref_pkt.a_in >> ref_pkt.b_in[4:0]) | (ref_pkt.a_in << (32 - ref_pkt.b_in[4:0]));
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.binv) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.binv = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = ref_pkt.a_in ^ (1 << ref_pkt.b_in[4:0]);
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.sh2add) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.sh2add = 0;
                        tmp_ap.zba = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            if (ref_pkt.ap.zba) begin
                                ref_pkt.result_ff = (ref_pkt.a_in << 2) + ref_pkt.b_in;
                                ref_pkt.error = 0;
                            end
                            else begin
                                ref_pkt.result_ff = 0;
                                ref_pkt.error = 1;
                            end
                        end
                    end
                    if (ref_pkt.ap.sub) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.sub = 0;
                        tmp_ap.zba = 0;
                        tmp_ap.slt = 0;
                        tmp_ap.max = 0;
                        tmp_ap.unsign = 0;

                        if (tmp_ap == 0 && !ref_pkt.ap.slt && !ref_pkt.ap.max) begin
                            flag = 1;

                            if (!ref_pkt.ap.zba) begin
                                ref_pkt.result_ff = ref_pkt.a_in - ref_pkt.b_in;

                                if (($signed(ref_pkt.a_in) >= 0 && $signed(ref_pkt.b_in) < 0 && $signed(ref_pkt.result_ff) < 0) ||
                                    ($signed(ref_pkt.a_in) < 0 && $signed(ref_pkt.b_in) >= 0 && $signed(ref_pkt.result_ff) >= 0)
                                ) begin
                                    ref_pkt.error = 1;
                                end
                                else begin
                                    ref_pkt.error = 0;
                                end
                            end
                            else begin
                                ref_pkt.result_ff = 0;
                                ref_pkt.error = 1;
                            end
                        end
                        else if (tmp_ap == 0 && ref_pkt.ap.slt && !ref_pkt.ap.max) begin
                            flag = 1;

                            if (ref_pkt.ap.sub) begin
                                if (ref_pkt.ap.unsign) begin
                                    if ($unsigned(ref_pkt.a_in) < $unsigned(ref_pkt.b_in)) begin
                                        ref_pkt.result_ff = 1;
                                    end
                                    else begin
                                        ref_pkt.result_ff = 0;
                                    end
                                end
                                else begin
                                    if ($signed(ref_pkt.a_in) < $signed(ref_pkt.b_in)) begin
                                        ref_pkt.result_ff = 1;
                                    end
                                    else begin
                                        ref_pkt.result_ff = 0;
                                    end
                                end
                                ref_pkt.error = 0;
                            end
                            else begin
                                ref_pkt.result_ff = 0;
                                ref_pkt.error = 0;
                            end
                        end
                        else if (tmp_ap == 0 && ref_pkt.ap.max && !ref_pkt.ap.slt) begin
                            flag = 1;
                            
                            if (ref_pkt.ap.sub == 1) begin
                                if ($signed(ref_pkt.a_in) > $signed(ref_pkt.b_in)) begin
                                    ref_pkt.result_ff = ref_pkt.a_in;
                                end
                                else begin
                                    ref_pkt.result_ff = ref_pkt.b_in;
                                end
                                ref_pkt.error = 0;
                            end
                            else begin
                                ref_pkt.result_ff = 0;
                                ref_pkt.error = 0;
                            end
                        end
                    end
                    if (ref_pkt.ap.ctz) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.ctz = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = 0;
                            for (i = 0; i < 32; i = i + 1) begin
                                if (ref_pkt.a_in[i] == 1'b1) break;
                                ref_pkt.result_ff += 1;
                            end
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.cpop) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.cpop = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = 0;
                            for (i = 0; i < 32; i = i + 1) begin
                                if (ref_pkt.a_in[i] == 1'b1) ref_pkt.result_ff += 1;
                            end
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.siext_b) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.siext_b = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = {{24{ref_pkt.a_in[7]}}, ref_pkt.a_in[7:0]};
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.pack) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.pack = 0;

                        if (tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = {ref_pkt.b_in[31:16], ref_pkt.a_in[15:0]};
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.grev) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.grev = 0;

                        if (tmp_ap == 0 && ref_pkt.b_in[4:0] == 5'd24) begin
                            flag = 1;
                            ref_pkt.result_ff = {ref_pkt.a_in[7:0], ref_pkt.a_in[15:8], ref_pkt.a_in[23:16], ref_pkt.a_in[31:24]};
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.ap.csr_write) begin
                        tmp_ap = ref_pkt.ap;
                        tmp_ap.csr_write = 0;
                        tmp_ap.csr_imm = 0;

                        if(tmp_ap == 0) begin
                            flag = 1;
                            ref_pkt.result_ff = ref_pkt.ap.csr_imm ? ref_pkt.b_in : ref_pkt.a_in;
                            ref_pkt.error = 0;
                        end
                    end
                    if (ref_pkt.csr_ren_in) begin
                        flag = 1;
                        ref_pkt.result_ff = ref_pkt.csr_rddata_in;
                        ref_pkt.error = 0;
                    end
                    if (!flag) begin
                        ref_pkt.result_ff = 0;
                        ref_pkt.error = 0;
                    end
                end
            end
        end
    endtask
endclass

import uvm_pkg::*;
import decode_in_pkg::*;

class test_top extends uvm_test;
    `uvm_component_utils(test_top)

    decode_in_configuration tst_config;
    decode_in_agent agent;
    decode_in_coverage coverage;

    function new(string name = "decode_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        tst_config = decode_in_configuration::type_id::create("config");
        agent = decode_in_agent::type_id::create("agent", this);
        uvm_config_db#(decode_in_configuration)::set(this, "agent", "decode_cfg", tst_config);
        coverage = decode_in_coverage::type_id::create("coverage", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.monitor.ap.connect(coverage.analysis_export);
    endfunction


    task run_phase(uvm_phase phase);
        decode_in_random_sequence seq;
        phase.raise_objection(this);
        for (int i = 0; i < 50; i++) begin
       
            seq = decode_in_random_sequence::type_id::create($sformatf("seq_%0d", i));
            seq.start(agent.sequencer);
        end
        phase.drop_objection(this);
    endtask
     
endclass 


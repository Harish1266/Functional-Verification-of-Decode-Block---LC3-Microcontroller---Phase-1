class decode_in_agent extends uvm_agent;
    `uvm_component_utils(decode_in_agent)

    decode_in_driver driver;
    decode_in_monitor monitor;
    decode_in_coverage cove;
    uvm_sequencer #(decode_in_transaction) sequencer;

    decode_in_configuration agn_config;

    uvm_active_passive_enum is_active = UVM_ACTIVE;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db#(decode_in_configuration)::get(this, "","decode_cfg", agn_config))
            `uvm_fatal("NOCFG", "uvm_config_db#(decode_in_configuration)::get() call for decode_configuration failed");

        agn_config = decode_in_configuration::type_id::create("configuration", this);

        is_active = UVM_ACTIVE;

        monitor = decode_in_monitor::type_id::create("monitor", this);

        cove = decode_in_coverage::type_id::create("cove", this);

        if (is_active == UVM_ACTIVE) begin
            driver = decode_in_driver::type_id::create("driver", this);
            sequencer = uvm_sequencer#(decode_in_transaction)::type_id::create("sequencer", this);
            agn_config.sequencer = sequencer;
        end
        
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        if (is_active == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end

        monitor.ap.connect(cove.analysis_export);

    endfunction

endclass


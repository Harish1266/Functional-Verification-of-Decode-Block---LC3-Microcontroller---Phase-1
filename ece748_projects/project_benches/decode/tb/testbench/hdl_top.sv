module hdl_top;
    import uvm_pkg::*;
    import decode_in_pkg::*;

    logic clock = 0;
    logic rst;

    decode_in_if bus(.clk(clock), .reset(rst));

    decode_in_monitor_bfm decode_pkg_in_mon_bfm(bus);
    decode_in_driver_bfm  decode_pkg_in_driver_bfm(bus);

    Decode dut(
        .clock(bus.clk),
        .reset(bus.reset),
        .enable_decode(bus.enable_decode),
        .dout(bus.dout),
        .E_Control(bus.E_control),
        .npc_in(bus.npc_in),
        .Mem_Control(bus.Mem_control),
        .W_Control(bus.W_control),
        .IR(bus.IR),
        .npc_out(bus.npc_out)
    );

    initial forever #5 clock = ~clock;

    initial begin
        rst = 1;
        #10 rst = 0;
    end

    initial begin
        uvm_config_db#(virtual decode_in_monitor_bfm)::set(null, "*", "monitor_bfm", decode_pkg_in_mon_bfm);
        uvm_config_db#(virtual decode_in_driver_bfm)::set(null, "*", "driver_bfm", decode_pkg_in_driver_bfm);
    end

   
endmodule

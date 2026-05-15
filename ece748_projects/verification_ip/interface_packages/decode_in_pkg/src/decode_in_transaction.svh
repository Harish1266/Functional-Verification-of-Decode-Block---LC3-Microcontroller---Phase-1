class decode_in_transaction extends uvm_sequence_item;
  `uvm_object_utils(decode_in_transaction)

  time start_time, end_time;

  rand bit [15:0] npc_in;
  bit enable_decode = 1'b1;
  rand bit [15:0] instr_dout;
  int transaction_view_h;

  rand bit [15:0] IR;
  bit [15:0] npc_out;
  bit [1:0] W_control;
  bit [5:0] E_control;

  constraint valid_opcodes {
    IR[15:12] dist {
      4'h1 := 1, 4'h2 := 1, 4'h3 := 1, 4'h5 := 1,
      4'h6 := 1, 4'h7 := 1, 4'h9 := 1, 4'hA := 1,
      4'hB := 1, 4'hC := 1, 4'hE := 1
    };
    IR[5] inside {1'b0, 1'b1};
  }

  function new(string name = "decode_in_transaction");
    super.new(name);
  endfunction

  virtual function void wave_view(int transaction_viewing_stream_h);
    transaction_view_h = $begin_transaction(transaction_viewing_stream_h, "decode_in_transaction", start_time);
    $add_attribute(transaction_view_h, IR, "IR");
    $add_attribute(transaction_view_h, npc_out, "npc_out");
    $add_attribute(transaction_view_h, E_control, "E_control");
    $add_attribute(transaction_view_h, W_control, "W_control");
    $end_transaction(transaction_view_h, end_time);
    $free_transaction(transaction_view_h);
  endfunction

  virtual function string convert2string();
    return $sformatf(" instr_dout:0x%x npc_in:0x%x npc_out:0x%x W_control:%b E_control:%b ",
                      instr_dout, npc_in, npc_out, W_control, E_control);
  endfunction
endclass

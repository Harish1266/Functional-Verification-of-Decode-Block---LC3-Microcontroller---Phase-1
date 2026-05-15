class decode_in_coverage extends uvm_subscriber #(decode_in_transaction);
  `uvm_component_utils(decode_in_coverage)
  
  covergroup isa_cg with function sample(decode_in_transaction tr);
    option.per_instance = 1;
    opcode_cp: coverpoint tr.IR[15:12] {
      bins ADD = {4'h1};
      bins LD  = {4'h2};
      bins ST  = {4'h3};
      bins AND = {4'h5};
      bins LDR = {4'h6};
      bins STR = {4'h7};
      bins NOT = {4'h9};
      bins LDI = {4'hA};
      bins STI = {4'hB};
      bins JMP = {4'hC};
      bins LEA = {4'hE};
      bins BR  = {4'h0};
    }
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    isa_cg = new();
  endfunction

  virtual function void write(decode_in_transaction t);
    isa_cg.sample(t);
  endfunction

endclass
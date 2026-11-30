class slave_sequencer extends uvm_sequencer #(apb_seq_item);
  
  `uvm_component_utils(slave_sequencer)
  
  uvm_tlm_analysis_fifo #(apb_seq_item) mon_req_fifo;

  
  function new(string name="slave_sequencer",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    mon_req_fifo = new("mon_req_fifo", this);
  endfunction
  
  
  
endclass

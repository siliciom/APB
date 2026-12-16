class slave_agent extends uvm_agent ;
  slave_sequencer sl_seqr;
  slave_driver sl_drv ;
  slave_monitor sl_mon ;
  
  `uvm_component_utils(slave_agent)
  
  function new(string name = "slave_agent",uvm_component parent= null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
      if (!uvm_config_db#(uvm_active_passive_enum)::get(this, "", "is_active", is_active))
      `uvm_info(get_name(), "is_active not found, using default UVM_ACTIVE", UVM_LOW)

        
    if(get_is_active() == UVM_ACTIVE)begin
     `uvm_info(get_name(), "This is Active agent", UVM_LOW)
      sl_seqr=slave_sequencer::type_id::create("sl_seqr",this);
      sl_drv=slave_driver::type_id::create("sl_drv",this);
    end
    else begin 
      `uvm_info(get_name(), "This is Passive agent", UVM_LOW)
    end
    sl_mon=slave_monitor::type_id::create("sl_mon",this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if(get_is_active()== UVM_ACTIVE)begin
	       sl_drv.seq_item_port.connect(sl_seqr.seq_item_export);
	   `uvm_info("slave_agnet","slave_drive is connected to slave_sequence",UVM_LOW);

    sl_mon.slave_analysis_port.connect( sl_seqr.mon_req_fifo.analysis_export);
  `uvm_info("slave_agnet","slave_monitor is connected to slave_sequencer",UVM_LOW);

    end
  endfunction
  
endclass

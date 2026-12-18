class apb_environment extends uvm_env;
  `uvm_component_utils(apb_environment)
  
  apb_master_agent mst_agent;
  slave_agent slv_agent;
  apb_scoreboard scb;
  apb_coverage cg;
  
  function new(string name = "apb_environment", uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    mst_agent = apb_master_agent :: type_id ::create("mst_agent",this);
    slv_agent = slave_agent ::type_id::create("slv_agent",this);
    scb = apb_scoreboard :: type_id :: create("scb",this);
    cg = apb_coverage :: type_id :: create("cg",this);

  endfunction
 // we conect the scb and moniter 
   function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
  // scb connection  ///////
     mst_agent.mst_monitor.analysis_port_tx.connect(scb.mst_imp_tx);
     `uvm_info(get_name(), "master monitor tx signal connected to scoreboard ", UVM_MEDIUM);

     slv_agent.sl_mon.ap.connect(scb.slv_imp_tx);
     `uvm_info(get_name(), "slave monitor tx signal connected to scoreboard ", UVM_MEDIUM);

     // coverage connection /////
     mst_agent.mst_monitor.analysis_port_tx.connect(cg.mst_tx_coverage);
     `uvm_info(get_name(), "master monitor tx signal connected to coverage ", UVM_MEDIUM);
    
  endfunction 
  
endclass  

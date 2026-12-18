class slave_monitor extends uvm_monitor;
  
  `uvm_component_utils(slave_monitor)
  
  virtual apb_interface vif;
  
  uvm_analysis_port #(apb_seq_item) slave_analysis_port;
  
  uvm_analysis_port #(apb_seq_item) ap;
 
  apb_seq_item trans_collected;


  function new(string name = "apb_monitor", uvm_component parent = null);
    super.new(name, parent);
    slave_analysis_port = new("slave_analysis_port", this);
    ap = new("ap",this);
  endfunction


  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual apb_interface)::get(this, "", "apb_master", vif)) begin
      `uvm_fatal("SLAVE_MON", "Virtual interface 'vif' not found in tx of uvm_config_db")
    end
//     if (!uvm_config_db#(virtual apb_interface)::get(this, "", "vif", rx)) begin
//       `uvm_fatal("SLAVE_MON", "Virtual interface 'vif' not found in rx of uvm_config_db")
//     end
  endfunction

 
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    
    forever begin 
      fork
        rx_signal();
      join
    end
  endtask


  task rx_signal();

    @(negedge vif.pclk);
    //if(tx.psel)
    if (vif.psel && !vif.penable )
    begin
      trans_collected = apb_seq_item::type_id::create("trans_collected");

      trans_collected.paddr   = vif.paddr;
      `uvm_info("SLAVE_MONITOR",$sformatf("paddr = %0h",trans_collected.paddr),UVM_LOW);
      trans_collected.pwrite  = vif.pwrite;
      trans_collected.pwdata = vif.pwdata;
      trans_collected.pprot = vif.pprot;
      trans_collected.pstrb = vif.pstrb;
      trans_collected.wait_states = vif.wait_states;




      `uvm_info("SLAVE_MONITOR",$sformatf("pwdata = %0h",trans_collected.pwdata),UVM_LOW);
      slave_analysis_port.write(trans_collected);
      `uvm_info("SLAVE_MONITOR",$sformatf("send the paddr = %0h to pstrb = %0h pprot = %0h the sequence",trans_collected.paddr, trans_collected.pstrb, trans_collected.pprot),UVM_LOW);
    end
    else if(vif.psel && vif.penable && vif.pready)
        begin

        trans_collected.paddr = vif.paddr;
        trans_collected.pwrite = vif.pwrite ;
        trans_collected.pwdata = vif.pwdata ;  
        trans_collected.prdata = vif.prdata;
        trans_collected.pslverr = vif.pslverr;
	trans_collected.pready = vif.pready;
          `uvm_info("SLAVE_MONITOR",$sformatf("  rx signal transfer of prdata = %0h",trans_collected.prdata),UVM_LOW);
          ap.write(trans_collected);
      end
  endtask
       
  
endclass
  

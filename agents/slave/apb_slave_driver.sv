class slave_driver extends uvm_driver #(apb_seq_item); 

  `uvm_component_utils(slave_driver) 

 
  virtual apb_interface vif; 

  apb_seq_item seq; 

  bit [31:0] mem[bit [31:0]];
  int wait_cnt;
  
  function new(string name = "slave_driver", uvm_component parent = null); 
    super.new(name, parent); 
  endfunction 

  function void build_phase(uvm_phase phase); 
    super.build_phase(phase); 
    if (!uvm_config_db#(virtual apb_interface)::get(this, "", "apb_master", vif)) begin 
      `uvm_fatal("SLAVE_DRV", "Virtual interface 'vif' not found in uvm_config_db") 
    end
    // get the wait count 
    if (!uvm_config_db#(int)::get(this, "", "WAIT_STATES", wait_cnt)) begin 
      `uvm_fatal("SLAVE_DRV", "Virtual interface 'vif' not found in uvm_config_db") 
    end 

     
  endfunction 

  task run_phase(uvm_phase phase); 
    super.run_phase(phase); 
 
    
    forever begin 
      seq_item_port.get_next_item(seq); 
      `uvm_info("SLAVE_DRIVER", "APB slave transfer sequence started", UVM_LOW) 
     
         
   
      drive();   
      
      `uvm_info("SLAVE_DRIVER", "APB slave transfer sequence done", UVM_LOW);
      seq_item_port.item_done(); 
       
    end 
  endtask 

  task drive();



     vif.pready  <= 1'b0; 
     vif.pslverr <= 1'b0;
    vif.wait_states <= 1'b0 ; 
    
    repeat(wait_cnt)begin
      @(posedge vif.pclk); 
    vif.pready <= 0 ;
    end
    
    
    @(posedge vif.pclk); 
    if (vif.pwrite == 1'b1) begin
	    if(vif.paddr <31'h32)begin
		    vif.pwdata <= seq.pwdata ;
		    mem[vif.paddr] = vif.pwdata;
		    `uvm_info("SLAVE_DRIVER", $sformatf("WRITE MEM -> Addr: %0h, Data: %0h", vif.paddr, vif.pwdata), UVM_LOW);
	    end
	    else begin
		     `uvm_info("SLAVE_DRIVER", "INVALID WRITE ADDRESS RECEIVED", UVM_LOW);
	     end
     end

       
    else begin
      if(mem.exists(vif.paddr)) begin
        vif.prdata <= mem[vif.paddr];
      end 
      else begin
        vif.prdata <= seq.prdata; 
      end
      `uvm_info("SLAVE_DRIVER", $sformatf("READ MEM -> Addr: %0h, Returning Data: %0h", vif.paddr, vif.prdata), UVM_LOW);
    end

     if(seq.paddr >= 31'h32)begin
	    vif.pslverr <= 1'b1 ;
	     `uvm_info("SLAVE_DRIVER", "PSLVERR ASSERTED - INVALID ADDRESS", UVM_LOW);
    end

    else begin
    vif.pslverr <= 1'b0; 
    `uvm_info("SLAVE_DRIVER", $sformatf("slave pslverr = %0d", vif.pslverr), UVM_LOW); 
       end
   

       vif.pready  = 1'b1 ;
       vif.wait_states = wait_cnt; 
    `uvm_info("SLAVE_DRIVER", $sformatf("slave pready = %0d wait_states = %0d", vif.pready,vif.wait_states), UVM_LOW);
    @(posedge vif.pclk);
     vif.pready  <= 1'b0; 
     vif.pslverr <= 1'b0; 
          
  endtask 

endclass


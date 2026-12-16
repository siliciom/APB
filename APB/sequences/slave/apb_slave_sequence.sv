class apb_reactive_seq extends uvm_sequence #(apb_seq_item);

  `uvm_object_utils(apb_reactive_seq)
  
  `uvm_declare_p_sequencer(slave_sequencer)

  bit[31:0]mem [bit [31:0]];
  
  function new(string name = "apb_reactive_seq");
    super.new(name);
  endfunction

  task body();
    
    apb_seq_item req; 
    apb_seq_item rsp;

    forever begin
      
      // Receive request observed by the monitor
      p_sequencer.mon_req_fifo.get(req);

      `uvm_info("SEQ",
        $sformatf("Request address = %h, write = %0b pstrb =%h pprot =%h wait_states=%0d",
                  req.paddr, req.pwrite , req.pstrb ,req.pprot , req.wait_state), UVM_LOW)

      // Prepare response for the slave driver
      rsp = apb_seq_item::type_id::create("rsp");

      start_item(rsp);

      rsp.paddr  = req.paddr;
      rsp.pwrite = req.pwrite;
      rsp.pprot = req.pprot ;
      rsp.pstrb = req.pstrb ; 
      rsp.pwdata = req.pwdata; 
      rsp.wait_state = req.wait_state ;
      
      if(req.pwrite) begin
        mem[req.paddr] = req.pwdata;
      end
      else begin 
        if(mem.exists(req.paddr))begin
          rsp.prdata = mem[req.paddr];
           
      `uvm_info("SEQ",
          $sformatf("--Request prdata = %0h, write = %0b pstrb =%h pprot =%h , wait_states = %0d",
                  rsp.prdata, rsp.pwrite,rsp.pstrb ,rsp.pprot,rsp.wait_state), UVM_LOW)
        end
        else begin
          rsp.prdata =$urandom ;
          
          mem[req.paddr] =rsp.prdata ;
          end
      end
      
      
      `uvm_info("SEQ",
          $sformatf("Request prdata = %0d, write = %0b",
                  rsp.prdata, rsp.pwrite), UVM_LOW)
      
      
      finish_item(rsp);
    end //forever
  endtask

endclass

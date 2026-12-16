class apb_W_error_sequence extends apb_base_sequence;
  `uvm_object_utils( apb_W_error_sequence)
  apb_seq_item seq; // sequence handel seq 

  function new(string name = "apb_W_error_sequence");
    super.new(name);
  endfunction
  
    task body;
   repeat(1)begin 
    seq = apb_seq_item::type_id::create("seq");
  
    start_item(seq); // assign the data     
    if (!seq.randomize() with {
            paddr == 32'h40;
	    pwrite == 1'd1; // write 
	    
	    	  })
     `uvm_error("S_SEQ", "randomize failed");

    finish_item(seq);
   end 
   
  endtask
  
endclass


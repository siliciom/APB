class apb_master_write_sequence extends apb_base_sequence;
  `uvm_object_utils( apb_master_write_sequence)
  apb_seq_item seq; // sequence handel seq 

  function new(string name = "apb_master_write_sequence");
    super.new(name);
  endfunction
  
  task body;
   repeat(1)begin 
    seq = apb_seq_item::type_id::create("seq");
  
    start_item(seq); // assign the data 
    
    if (!seq.randomize() with {
          pwrite == 1; // write opertion 
	 	  })
      `uvm_error("S_SEQ", "randomize failed"); 
 
    finish_item(seq);
   end // repeat  
   
  endtask  
endclass


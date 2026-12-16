class apb_write_read_error_sequence extends apb_base_sequence;
  `uvm_object_utils( apb_write_read_error_sequence)
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_write_read_error_sequence");
    super.new(name);
  endfunction
  
  task body;
  
  repeat(1) begin
      seq = apb_seq_item::type_id::create("seq"); 
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  paddr == 32'h45;
                    })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq); 
    readdr.push_back(seq.paddr);

    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 0;
	  paddr == readdr[i];
                  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);
    
    end // for loop
   
  endtask
  
endclass

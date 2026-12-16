class apb_master_strobe_sequence extends apb_base_sequence;
  `uvm_object_utils(apb_master_strobe_sequence)
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_master_strobe_sequence");
    super.new(name);
  endfunction
  
  task body;
  
  repeat(10) begin
      seq = apb_seq_item::type_id::create("seq"); 
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  paddr == 32'd11;
	  pstrb inside {4'b0001, 4'b0100,4'b0010};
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


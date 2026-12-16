class apb_master_wr_wr_re_re_sequence extends apb_base_sequence;
  `uvm_object_utils(apb_master_wr_wr_re_re_sequence )
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];
  int no_repeat = 1;

  function new(string name = "apb_master_wr_wr_re_re_sequence");
    super.new(name);
  endfunction
  
  task body;
   seq = apb_seq_item::type_id::create("seq"); 
    for (i = 0; i<no_repeat; i++)begin 
   // repeat(5) begin
   
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq); 
    readdr.push_back(seq.paddr);
    end // for loop
    for (i = 0; i<no_repeat; i++)begin
    seq = apb_seq_item::type_id::create("seq");  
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
////////////////


class apb_master_reset_sequence extends apb_base_sequence;
  `uvm_object_utils( apb_master_reset_sequence)
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_master_reset_sequence");
    super.new(name);
  endfunction
  
 task body;
  seq = apb_seq_item::type_id::create("seq");
  fork
   begin
    start_item(seq);    
     if (!seq.randomize() with {
          pwrite == 1;
	 	  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);
   end

   begin
    //repeat(3) @(posedge $root.tb_top.mst_intf.pclk);
    wait (($root.tb_top.mst_intf.psel === 1'b1) && ($root.tb_top.mst_intf.penable === 1'b1))
      @(negedge $root.tb_top.mst_intf.pclk);
      `uvm_info("R_SEQ","start the mid reset", UVM_MEDIUM)
     $root.tb_top.mst_intf.preset = 0;
    repeat(3) @(posedge $root.tb_top.mst_intf.pclk);
      $root.tb_top.mst_intf.preset = 1;
      `uvm_info("R_SEQ","ended the mid reset", UVM_MEDIUM)

   end 
  join

   readdr.push_back(seq.paddr);

    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 0;
	  paddr == readdr[i];
                  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);
    
    
 endtask
  
endclass 


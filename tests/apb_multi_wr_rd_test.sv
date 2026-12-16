class apb_multi_wr_rd extends apb_base_test;

     apb_multi_wr_rd_seq seq_M;

//apb_multi_wr_rd_seq



 `uvm_component_utils(apb_multi_wr_rd)

  
function new(string name="apb_multi_wr_rd",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_multi_wr_rd","Entered_apb_multi_wr_rd_test ",UVM_LOW);
    phase.raise_objection(this);
    seq_M = apb_multi_wr_rd_seq::type_id::create("seq_M");
     seq= apb_reactive_seq::type_id::create("seq");
    if(env.agn2.get_is_active() == UVM_ACTIVE) begin
      fork
       seq.start(env.agn2.sl_seqr);
     join_none
   end
   
 seq_M.start(env.agn1.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_multi_wr_rd","completed_apb_multi_wr_rd_test ",UVM_LOW);

 endtask
endclass


class apb_master_wr_wr_re_re extends apb_base_test;

    apb_master_wr_wr_re_re_sequence seq_wr ;





 `uvm_component_utils(apb_master_wr_wr_re_re)

  
function new(string name="apb_master_wr_wr_re_re",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_master_wr_wr_re_re","Entered_apb_master_wr_wr_re_re_test ",UVM_LOW);
    phase.raise_objection(this);
seq_wr =apb_master_wr_wr_re_re_sequence ::type_id::create("seq_wr");
  seq= apb_reactive_seq::type_id::create("seq");
    if(env.agn2.get_is_active() == UVM_ACTIVE) begin
      fork
       seq.start(env.agn2.sl_seqr);
     join_none
   end


 seq_wr.start(env.agn1.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_master_wr_wr_re_re","completed_apb_master_wr_wr_re_re_test ",UVM_LOW);

 endtask
endclass


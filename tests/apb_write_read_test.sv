class apb_write_read_test extends apb_base_test;

  apb_master_w_r_sequence   seq_W_R ;



 `uvm_component_utils(apb_write_read_test)

  
function new(string name="apb_write_read_test",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_write_read_test","Entered_read_test ",UVM_LOW);
    phase.raise_objection(this);
  seq_W_R =apb_master_w_r_sequence::type_id::create("seq_W_R");
   seq= apb_reactive_seq::type_id::create("seq");
    if(env.slv_agent.get_is_active() == UVM_ACTIVE) begin
      fork
       seq.start(env.slv_agent.sl_seqr);
     join_none
   end


 seq_W_R.start(env.mst_agent.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_write_read_test","completed_read_test ",UVM_LOW);

 endtask
endclass


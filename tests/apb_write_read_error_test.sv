class apb_write_read_error extends apb_base_test;

    `uvm_component_utils(apb_write_read_error)
    apb_write_read_error_sequence seq_wr_e ;

 
  
function new(string name="apb_write_read_error",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_write_read_error","Entered_write_read_error_test ",UVM_LOW);
    phase.raise_objection(this);
   seq= apb_reactive_seq::type_id::create("seq");
   seq_wr_e = apb_write_read_error_sequence::type_id::create("seq_wr_e");

    if(env.slv_agent.get_is_active() == UVM_ACTIVE) begin
      fork
       seq.start(env.slv_agent.sl_seqr);
     join_none
   end


 seq_wr_e.start(env.mst_agent.mst_seqr);

    phase.drop_objection(this);
     `uvm_info("apb_write_read_error","completed_write_read_error_test ",UVM_LOW);

 endtask
endclass

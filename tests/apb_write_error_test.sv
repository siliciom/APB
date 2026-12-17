///write error test////////////////////
class apb_write_error_test extends apb_base_test;
  `uvm_component_utils(apb_write_error_test)
   apb_W_error_sequence seq_W;

 function new (string name = "apb_write_error_test", uvm_component parent);
    super.new (name, parent);
 endfunction
 //////////////////////////
 //call the run_testcase task from base test and assign the sequnece

  task run_phase(uvm_phase phase);
    
    `uvm_info("apb_write_error_test","Entered_write_error_test ",UVM_LOW);
    phase.raise_objection(this);
  seq_W = apb_W_error_sequence::type_id::create("seq_W");
  seq= apb_reactive_seq::type_id::create("seq");
  if(env.slv_agent.get_is_active() == UVM_ACTIVE) begin
   fork
    seq.start(env.slv_agent.sl_seqr);
 
   join_none
  end
  
  seq_W.start(env.mst_agent.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_write_error_test","completed_write_error_test ",UVM_LOW);

 endtask


endclass

class apb_read_error_test extends apb_base_test;

  apb_R_error_sequence seq_E ;




 `uvm_component_utils(apb_read_error_test)

  
function new(string name="apb_read_error_test",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_read_error_test","Entered_read_errortest ",UVM_LOW);
    phase.raise_objection(this);
   seq_E = apb_R_error_sequence::type_id::create("seq_E");

     seq= apb_reactive_seq::type_id::create("seq");
    if(env.slv_agent.get_is_active() == UVM_ACTIVE) begin
      fork
       seq.start(env.slv_agent.sl_seqr);
     join_none
   end
 seq_E.start(env.mst_agent.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_read_error_test","completed_read_error_test ",UVM_LOW);

 endtask
endclass


class apb_write_error_test extends apb_base_test;

  apb_W_error_sequence seq_W;

 `uvm_component_utils(apb_write_error_test)

  
function new(string name="apb_write_error_test",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_write_error_test","Entered_write_error_test ",UVM_LOW);
    phase.raise_objection(this);
  seq_W = apb_W_error_sequence::type_id::create("seq_W");
  seq= apb_reactive_seq::type_id::create("seq");
  if(env.agn2.get_is_active() == UVM_ACTIVE) begin
   fork
    seq.start(env.agn2.sl_seqr);
 
   join_none
  end
  
 seq_W.start(env.agn1.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_write_error_test","completed_write_error_test ",UVM_LOW);

 endtask
endclass


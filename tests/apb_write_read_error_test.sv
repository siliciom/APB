class apb_write_read_error extends apb_base_test;

    apb_write_read_error_sequence seq_wr_e ;





 `uvm_component_utils(apb_write_read_error)

  
function new(string name="apb_write_read_error",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_write_read_error","Entered_write_read_error_test ",UVM_LOW);
    phase.raise_objection(this);
  seq_wr_e = apb_write_read_error_sequence::type_id::create("seq_wr_e");
 seq= apb_reactive_seq::type_id::create("seq");
    if(env.agn2.get_is_active() == UVM_ACTIVE) begin
      fork
       seq.start(env.agn2.sl_seqr);
     join_none
   end


 seq_wr_e.start(env.agn1.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_write_read_error","completed_write_read_error_test ",UVM_LOW);

 endtask
endclass

class apb_write_test extends apb_base_test;

	 apb_write_sequence     seqe ;

 `uvm_component_utils(apb_write_test)

  
function new(string name="apb_write_test",uvm_component parent = null);
    super.new(name,parent);
    endfunction

  
 
 task run_phase(uvm_phase phase);
    
    `uvm_info("apb_write_test","Entered_write_test ",UVM_LOW);
    phase.raise_objection(this);
     seq= apb_reactive_seq::type_id::create("seq");
      if(env.agn2.get_is_active() == UVM_ACTIVE) begin
       fork
        seq.start(env.agn2.sl_seqr);
        join_none
      end

     seqe =  apb_write_sequence::type_id::create("seqe");
     seqe.start(env.agn1.mst_seqr);
    phase.drop_objection(this);
     `uvm_info("apb_write_test","completed_write_test ",UVM_LOW);

 endtask
endclass


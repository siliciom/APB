///strobe test////////////////////
class apb_strobe_test extends apb_base_test;
  `uvm_component_utils(apb_strobe_test)
  
  apb_master_strobe_sequence mst_seq_strb;

 function new (string name = "apb_strobe_test", uvm_component parent);
    super.new (name, parent);
 endfunction
 //////////////////////////
 //call the run_testcase task from base test and assign the sequnece
 
  task run_phase(uvm_phase phase);
    
   `uvm_info("Master_strobe_test", "Entered the strobe test sequence", UVM_LOW)

    phase.raise_objection(this);
     mst_seq_strb = apb_master_strobe_sequence::type_id::create("mst_seq_strb"); // strobe test start opertion
     seq= apb_reactive_seq::type_id::create("seq");
     if(env.slv_agent.get_is_active() == UVM_ACTIVE) begin
       fork
         seq.start(env.slv_agent.sl_seqr);
       join_none
     end
    
     mst_seq_strb.start(env.mst_agent.mst_seqr); // start the seq
    phase.drop_objection(this);
  `uvm_info("Master_strobe_test", "COMPLETED the strobe test sequence", UVM_LOW)
 endtask

endclass
///////////////////////////////

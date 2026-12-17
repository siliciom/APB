///write reset test////////////////////
class apb_mid_reset_test extends apb_base_test;
  `uvm_component_utils(apb_mid_reset_test)

  apb_master_reset_sequence mst_seq_w_rst; // sequence call 

 function new (string name = "apb_mid_reset_test", uvm_component parent);
    super.new (name, parent);
 endfunction
 //////////////////////////
 //call the run_testcase task from base test and assign the sequnece
  

  task run_phase(uvm_phase phase);
    
    `uvm_info("master_mid_reset_test", "Entered the mid reset test sequence", UVM_LOW)
     phase.raise_objection(this);
      mst_seq_w_rst = apb_master_reset_sequence::type_id::create("mst_seq_w_rst"); // multiple write and read opertion
     seq= apb_reactive_seq::type_id::create("seq");
     if(env.slv_agent.get_is_active() == UVM_ACTIVE) begin
       fork
         seq.start(env.slv_agent.sl_seqr);
       join_none
     end
    
     mst_seq_w_rst.start(env.mst_agent.mst_seqr); // start the seq
    phase.drop_objection(this);
    `uvm_info("master_mid_reset _test", "Completed the mid reset test sequence", UVM_LOW)
 endtask

endclass
///////////////////////////////

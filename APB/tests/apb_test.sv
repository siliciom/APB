/*class apb_test extends uvm_test;
  
  apb_environment  env ;
  
 // apb_master_write_sequence     seqe ;
  //apb_master_write_read_sequence   seq_W_R ;
//  apb_master_read_sequence    seq_R ;
 // apb_R_error_sequence seq_E ;
 // apb_W_error_sequence seq_W;
//  apb_write_read_error_sequence seq_WR ;
 // apb_multi_wr_rd_seq seq_M;
  apb_master_wr_wr_re_re_sequence seq_wr ;
   
 
//apb_master_reset_sequence seq_rst;
  apb_reactive_seq  seq ;
  `uvm_component_utils(apb_test)
  
  function new(string name="apb_test",uvm_component parent = null);
    super.new(name,parent);
   
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = apb_environment::type_id::create("env", this);
  endfunction
  
  function void end_of_elaboration_phase(uvm_phase phase);
	  super.end_of_elaboration_phase(phase);
	  uvm_top.print_topology();
  endfunction


   
  task run_phase(uvm_phase phase);
    
    
    phase.raise_objection(this);
  // seqe =  apb_master_write_sequence ::type_id::create("seqe");
//   seq_W_R =apb_master_write_read_sequence::type_id::create("seq_W_R");
//   seq_R =  apb_master_read_sequence ::type_id::create("seq_R");
 //  seq_E = apb_R_error_sequence::type_id::create("seq_E");
 //  seq_M = apb_multi_wr_rd_seq::type_id::create("seq_M");
  //  seq_rst =apb_master_reset_sequence::type_id::create("seq_rst");
    seq_wr =apb_master_wr_wr_re_re_sequence ::type_id::create("seq_wr");
 // seq_W = apb_W_error_sequence::type_id::create("seq_W");
 // seq_WR = apb_write_read_error_sequence::type_id::create("seq_WR");
   seq= apb_reactive_seq::type_id::create("seq");

 if(env.agn2.get_is_active() == UVM_ACTIVE) begin
  fork
    seq.start(env.agn2.sl_seqr);
 
  join_none
  end
    //seqe.start(env.agn1.mst_seqr);
  //  seq_W_R.start(env.agn1.mst_seqr);
   // seq_R.start(env.agn1.mst_seqr);
   // seq_E.start(env.agn1.mst_seqr);
   // seq_W.start(env.agn1.mst_seqr);
    //seq_WR.start(env.agn1.mst_seqr);
  //  seq_rst.start(env.agn1.mst_seqr);
    seq_wr.start(env.agn1.mst_seqr);
   //  seq_M.start(env.agn1.seqr);

        #200;
    
    phase.drop_objection(this);
    
  endtask
  
  
endclass*/

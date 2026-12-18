
`uvm_analysis_imp_decl(_cov_mst_tx)

class apb_coverage extends uvm_component;
  `uvm_component_utils(apb_coverage)
  uvm_analysis_imp_cov_mst_tx #(apb_seq_item, apb_coverage) mst_tx_coverage; // tlm port 
  
   apb_seq_item tx_item, rx_item; // apb_seq_item 
  covergroup cg_tx;

     apb_paddr_tx : coverpoint tx_item.paddr { bins low = {[0:7]};
                                                bins mid = {[8:15]};
                                                bins high = {[16:31]};
                                               }  

    apb_pwdata_tx : coverpoint tx_item.pwdata { 
	                                        bins low = {[32'h0000_0000:32'h0000_00ff]};
                                                bins mid = {[32'h0000_0100:32'h7fff_ffff]};
                                                bins high = {[32'h8000_0000:32'hffff_ffff]};
                                               }

   apb_prdata_tx : coverpoint tx_item.prdata { 
	                                        bins low = {[32'h0000_0000:32'h0000_00ff]};
                                                bins mid = {[32'h0000_0100:32'h7fff_ffff]};
                                                bins high = {[32'h8000_0000:32'hffff_ffff]};
                                               }
					       			       
    apb_pwrite_tx : coverpoint tx_item.pwrite { bins read = {0};
                                                bins write = {1};
                                              }
    
    apb_pslverr_tx : coverpoint tx_item.pslverr { bins good = {0};
                                                  bins error = {1};
                                                }

    apb_pstrb_tx : coverpoint tx_item.pstrb {  bins byte_0 = {4'b0001}; //1
						 bins byte_1 = {4'b0010}; //2
						 bins byte_2 = {4'b0100}; //3
						 bins byte_3 = {4'b1000}; //4
						 bins half_word = {4'b0011, 4'b1100}; // 3, 12
						 bins full_word = {4'b1111}; // 15 
						 bins mutiple = {4'b0101, 4'b0110, 4'b0111,
							         4'b1001, 4'b1010, 4'b1011,
							         4'b1101, 4'b1110}; // 5, 6,7,9,11,13,14 
                                               }

    apb_pprot_tx : coverpoint tx_item.pprot { bins data_secure_normal          = {3'b000};
                                              bins data_secure_privliged       = {3'b001};
					      bins data_non_secure_normal      = {3'b010};
                                              bins data_non_secure_privliged   = {3'b011};
					      bins instr_secure_normal         = {3'b100};
					      bins instr_secure_privliged      = {3'b101};
					      bins instr_non_secure_normal     = {3'b110};
					      bins instr_non_secure_privliged  = {3'b111};
                                             }

    pwriteXpaddr : cross apb_pwrite_tx, apb_paddr_tx;
    paddrXpwdata : cross apb_paddr_tx, apb_pwdata_tx;
    
       
  endgroup
  
    function new(string name = "apb_coverage", uvm_component parent);
    super.new(name, parent);
      cg_tx = new();
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
     mst_tx_coverage = new("mst_rx_coverage", this);
 endfunction
  
  function void write_cov_mst_tx(apb_seq_item t);
    tx_item = t;
     `uvm_info("COV", $sformatf("the pwdata in hex = %0h, dec = %0h",tx_item.pwdata, tx_item.pwdata),UVM_LOW)
    cg_tx.sample();

  endfunction
 
  function void report_phase(uvm_phase phase);
	`uvm_info("COV", $sformatf(" FUNCTIONAL COVERAGE = %0.2f%%", cg_tx.get_coverage()),UVM_LOW)
  endfunction


endclass

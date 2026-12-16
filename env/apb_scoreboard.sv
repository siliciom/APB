`uvm_analysis_imp_decl(_mst_tx)
`uvm_analysis_imp_decl(_slv_tx)

class apb_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(apb_scoreboard)
  uvm_analysis_imp_mst_tx #(apb_seq_item, apb_scoreboard) mst_imp_tx;
  
  uvm_analysis_imp_slv_tx #(apb_seq_item, apb_scoreboard) slv_imp_tx;
  
  function new(string name = "apb_scoreboard", uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    mst_imp_tx = new("mst_imp_tx", this); // analysis port 
    
    slv_imp_tx = new("slv_imp_tx", this);
  endfunction
        
  apb_seq_item mst_tx [$];
  apb_seq_item slv_tx [$];
 
 function void flush_queus();
	 mst_tx.delete();
         slv_tx.delete();
  `uvm_info("SCB_DEBUG", "reset asserted so the ques is deletaed", UVM_MEDIUM);
  endfunction
  /// master tx signal and salve tx signal 
  function void write_mst_tx(apb_seq_item scb_item);
	if($root.tb_top.mst_intf.preset === 0)begin
           flush_queus();
           return;
	end
    `uvm_info("SCB_DEBUG", "MASTER TX RECEIVED", UVM_NONE)
    mst_tx.push_back(scb_item);
    compare();
  endfunction
  
  function void write_slv_tx(apb_seq_item scb_item);
       if($root.tb_top.mst_intf.preset === 0)begin
           flush_queus();
           return;
	end
    `uvm_info("SCB_DEBUG", "salve tx RECEIVED", UVM_NONE)
    slv_tx.push_back(scb_item);
    compare();
  endfunction
  
  function void compare();
    
    apb_seq_item m_tx, s_tx;
    
    while ((mst_tx.size() > 0) && (slv_tx.size() > 0)) begin
      m_tx = mst_tx.pop_front();
      s_tx = slv_tx.pop_front();

     if ((m_tx.paddr  === s_tx.paddr)  && (m_tx.pwrite === s_tx.pwrite)) begin
        // For write transfers, compare write data
        if (m_tx.pwrite === 1'b1) begin
          if ((m_tx.pwdata === s_tx.pwdata) && (m_tx.pstrb === s_tx.pstrb)) begin
            `uvm_info("REQ_PASS",$sformatf("WRITE REQUEST PASS: addr=%0h wdata=%0h pstrb= %0b, pprot = %0b",m_tx.paddr, m_tx.pwdata, m_tx.pstrb, m_tx.pprot), UVM_LOW)
          end
          else begin
            `uvm_error("REQ_FAIL", "WRITE REQUEST FAIL: pwdata or pstrb mismatch")
          end
        end
        else begin
          `uvm_info("REQ_PASS",  $sformatf("READ REQUEST PASS: addr=%0h", m_tx.paddr), UVM_LOW)
        end

      end
      else begin
        `uvm_error("REQ_FAIL", "REQUEST FAIL: Master TX does not match Slave TX")
      end  
    
    if ((s_tx.pready  === m_tx.pready)  && (s_tx.pslverr === m_tx.pslverr)) begin
        // For read transfers, compare read data
        if (s_tx.pwrite === 1'b0) begin
          if (s_tx.prdata === m_tx.prdata) begin
            `uvm_info("RSP_PASS",$sformatf("READ RESPONSE PASS: prdata=%0h", s_tx.prdata), UVM_LOW)
          end
          else begin
            `uvm_error("RSP_FAIL",$sformatf("READ DATA MISMATCH: Slave=%0h Master=%0h", s_tx.prdata, m_tx.prdata))
          end
        end
        else begin
          `uvm_info("RSP_PASS", "WRITE RESPONSE PASS: pready and pslverr matched", UVM_LOW)
        end
      end
      else begin
        `uvm_error("RSP_FAIL", "RESPONSE FAIL: Slave TX does not match Master TX")
      end
    end // while
     
  endfunction  
    
endclass

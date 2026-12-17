module tb_top;
import apb_pkg::*;

  bit clk;
  bit rst;
  always #5 clk = ~clk;


  initial begin
	    clk = 0;
	    rst = 0;
	    #10 rst = 1;
  end
 
  apb_interface mst_intf(clk, rst);
  
  //// THE pre processer
  `ifdef with_wait_states
     localparam int WAIT = 2;
   `elsif no_wait_states 
     localparam int WAIT = 0;
    `endif
  //////////// 

  /* apb4_slave_dut #(.WAIT_CYCLES(WAIT)) dut (
  .pclk    (mst_intf.pclk),
  .presetn (mst_intf.preset),
  .psel    (mst_intf.psel),
  .penable (mst_intf.penable),
  .pwrite  (mst_intf.pwrite),
  .paddr   (mst_intf.paddr),
  .pwdata  (mst_intf.pwdata),
  .pstrb   (mst_intf.pstrb),
  .pprot   (mst_intf.pprot),
  .pready  (mst_intf.pready),
  .prdata  (mst_intf.prdata),
  .pslverr (mst_intf.pslverr) );   */



   initial begin
      // interface set to the driver to send the vlaue 
      uvm_config_db#(virtual apb_interface)::set(null,"*", "apb_master",mst_intf); 

      uvm_config_db#(int)::set(null,"*","WAIT_STATES",WAIT);

    //function call fron the coverage to the agent passive or active 
     set_agent_modes();
  end
  
  initial begin
	  // run the test 
         run_test(" "); 
  end

endmodule
  

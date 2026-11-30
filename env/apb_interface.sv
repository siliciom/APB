interface apb_interface(  input logic pclk,
  input logic prst);
  
   

  logic penable;
  logic psel ;
  logic [`ADDR_WIDTH - 1:0] paddr;
  logic [`DATA_WIDTH - 1:0] pwdata;
  logic [`DATA_WIDTH - 1:0] prdata;
  logic pwrite ;
 
  logic pready ;
  logic pslverr ;
  logic [7:0] wait_state ; 
  
 

 //PENABLE requires PSEL
  	property psel_check;
    		@(posedge pclk)
    		if (prst)
    			penable |-> psel;
 	 endproperty

  	assert property(psel_check)
    	else `uvm_error("interface","PSEL assertion failed");

	// idle
	property idle_check;
		@(posedge pclk)
		if(prst)
			(!psel) |-> (!penable);
	endproperty

	assert property(idle_check)
	else `uvm_error("interface","Idle to setup assertion failed"); 

  	// Setup to Access
  	property setup_check;
    		@(posedge pclk)
    		if (prst)
    			(psel && !penable) |=> (psel && penable);
  	endproperty

  	assert property(setup_check)
    	else `uvm_error("interface","Setup to Access assertion failed");

  	// Address stability during wait states
  	property write_data_stable;
		@(posedge pclk)
		disable iff(!prst)
		(psel && penable && !pready)
		|-> $stable(paddr);
       endproperty
  	assert property(write_data_stable)
    	else `uvm_error("interface","Address and wdata stability assertion failed");


	property apb_write_data_stable;
	      	@(posedge pclk)
		disable iff(!prst)
		(psel && penable && !pready)
		|=> (psel && penable && $stable({paddr, pwdata, pwrite}));
	endproperty
	assert property(apb_write_data_stable)
	else
		`uvm_error("APB_ASSERTION",
  "APB address, write data or control changed during wait state")

endinterface

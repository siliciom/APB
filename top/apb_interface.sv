
interface apb_interface ( input bit clk, rst);
  
  logic pclk;
  logic preset;
  
  logic psel;
  logic penable;
  logic [`ADDRS_WIDTH-1:0] paddr;
  logic pwrite;
  logic [`DATA_WIDTH-1:0] pwdata;
  logic [2:0] pprot;
  logic [(`DATA_WIDTH/8)-1:0] pstrb;
  
  logic [7:0] wait_states;  //check 
  
  
  logic [`DATA_WIDTH-1:0] prdata;
  logic pready;
  logic pslverr;
  
  assign pclk = clk;
  assign preset = rst;
 
 // assertion ////////////////
 
 property preset_check;
	 @(posedge pclk)
	 !$isunknown(preset);
 endproperty
  assert property(preset_check)
    else $fatal(1,"APB ERROR:  preset is unknown ");

  property psel_check;
	 @(posedge pclk)
	  !$isunknown(psel);
 endproperty
  assert property(psel_check)
    else $fatal(1,"APB ERROR:  psel_check is unknown ");

 property idle_check;
	 @(posedge pclk)
	 disable iff(!preset)
	 (!psel) |-> (!penable);
 endproperty

 assert property(idle_check)
    else $fatal(1,"APB ERROR:  idel_check is unknown ");


 property setup_to_access;
	 @(posedge pclk)
	 disable iff(!preset)
	 (psel && !penable) |=> (psel && penable);
  endproperty

  assert property(setup_to_access)
    else $fatal(1,"APB ERROR:  setup_to_access is unknown ");

 property addr_stable;
    @(posedge pclk)
    disable iff(!preset)
    (psel && penable && !pready)
    |=> $stable(paddr);
  endproperty

  assert property(addr_stable)
    else $fatal(1,"APB ERROR:  addr_stable is unknown ");


  // Write data stability
  property wdata_stable;
    @(posedge pclk) 
    disable iff(!preset)
    (psel && penable && !pready && pwrite)
    |=> $stable(pwdata);
  endproperty

  assert property(wdata_stable)
    else $fatal(1,"APB ERROR:  wdata_stable is unknown ");


endinterface

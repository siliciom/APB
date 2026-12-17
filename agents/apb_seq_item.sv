class apb_seq_item extends uvm_sequence_item;
 /// APB Signals ////////////////// 
 rand bit [`ADDRS_WIDTH-1:0] paddr;
 rand bit pwrite;
 rand bit [`DATA_WIDTH-1:0] pwdata;
 rand bit [2:0] pprot;
  bit [7:0]  wait_states;
  
 rand bit [(`DATA_WIDTH/8)-1:0]pstrb ;
  
  bit psel;
  bit penable;
  
  bit [`DATA_WIDTH-1 :0] prdata;
  bit pready;
  bit pslverr;


 // bit clk;
 // bit preset; 


  `uvm_object_utils_begin(apb_seq_item)
    `uvm_field_int(paddr,   UVM_ALL_ON)
    `uvm_field_int(psel,   UVM_ALL_ON)
    `uvm_field_int(penable,   UVM_ALL_ON)
    `uvm_field_int(pwrite,  UVM_ALL_ON)
    `uvm_field_int(pwdata,  UVM_ALL_ON)
    `uvm_field_int(pprot,   UVM_ALL_ON)
    `uvm_field_int(pstrb,   UVM_ALL_ON)
    `uvm_field_int(prdata,  UVM_ALL_ON)
    `uvm_field_int(pready,  UVM_ALL_ON)
    `uvm_field_int(pslverr, UVM_ALL_ON)
    `uvm_field_int(wait_states, UVM_ALL_ON)
 
    
  `uvm_object_utils_end

  function new(string name = "apb_seq_item");
    super.new(name);
  endfunction
  
  constraint c1 { 
    pwrite dist { 0 := 50, 1:= 50 };
                 }
 
  constraint c2 { paddr inside {[32'h00:32'h60]}; }

  constraint c3 { pwdata inside {[32'h00:32'hffff_ffff]}; }



   constraint c4 {
	 pstrb inside {[1:15]};
	        }


 	  
endclass

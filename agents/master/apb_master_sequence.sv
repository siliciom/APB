class apb_master_write_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils( apb_master_write_sequence)
  apb_seq_item seq; // sequence handel seq 

  function new(string name = "apb_master_write_sequence");
    super.new(name);
  endfunction
  
  task body;
   repeat(1)begin 
    seq = apb_seq_item::type_id::create("seq");
  
    start_item(seq); // assign the data 
//     seq.paddr = 32'd704; 
//     seq.pwdata = 32'd896;
//     seq.pwrite = 1;
//     seq.pstrb = 4'b0011;
    
    if (!seq.randomize() with {
          pwrite == 1;
	 	  })
      `uvm_error("S_SEQ", "randomize failed");
     // seq.pstrb = 4'b0001;
 
    finish_item(seq);
   end 
   
  endtask
  
endclass

class apb_master_read_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils( apb_master_read_sequence)
  apb_seq_item seq; // sequence handel seq 

  function new(string name = "apb_master_read_sequence");
    super.new(name);
  endfunction
  
  task body;
    repeat(1)begin
    seq = apb_seq_item::type_id::create("seq");
    start_item(seq); // assign the data 
    
    if (!seq.randomize() with {
          pwrite == 0;
          pstrb == 4'b0000;
          })
      `uvm_error("S_SEQ", "randomize failed");
   // seq.pstrb = 4'b0000;
     finish_item(seq);
    end // repeat 
   
  endtask
  
endclass

class apb_master_write_read_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils( apb_master_write_read_sequence)
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_master_write_read_sequence");
    super.new(name);
  endfunction
  
  task body;
  
  repeat(1) begin
      seq = apb_seq_item::type_id::create("seq"); 
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  paddr == 32'd12;
                    })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq); 
    readdr.push_back(seq.paddr);

    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 0;
	  paddr == readdr[i];
                  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);
    
    end // for loop
   
  endtask
  
endclass

class apb_master_wr_wr_re_re_sequence extends uvm_sequence;
  `uvm_object_utils(apb_master_wr_wr_re_re_sequence )
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_master_wr_wr_re_re_sequence");
    super.new(name);
  endfunction
  
  task body;
   seq = apb_seq_item::type_id::create("seq"); 
    for (i = 0; i<3; i++)begin 
   // repeat(5) begin
   
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq); 
    readdr.push_back(seq.paddr);
    end // for loop
    for (i = 0; i<3; i++)begin
    seq = apb_seq_item::type_id::create("seq");  
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 0;
	  paddr == readdr[i];
          })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);

    end // for loop
   
  endtask
  
endclass
////////////////
class apb_master_strobe_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils(apb_master_strobe_sequence)
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_master_strobe_sequence");
    super.new(name);
  endfunction
  
  task body;
  
  repeat(1) begin
      seq = apb_seq_item::type_id::create("seq"); 
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  paddr == 32'd11;
	  pstrb == 4'b1111;
                    })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq); 
    readdr.push_back(seq.paddr);

    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 0;
	  paddr == readdr[i];
                  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);
    
    end // for loop
   
  endtask
  
endclass
///////////
class apb_master_prot_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils(apb_master_prot_sequence )
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_master_prot_sequence ");
    super.new(name);
  endfunction
  
  task body;
  
  repeat(1) begin
      seq = apb_seq_item::type_id::create("seq"); 
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  paddr == 32'd11;
	  pprot == 4'b111;
                    })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq); 
    readdr.push_back(seq.paddr);

    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 0;
	  paddr == readdr[i];
	  pprot == 4'b111;
                  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);
    
    end // for loop
   
  endtask
  
endclass

/////////// error class /////////
class apb_W_error_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils( apb_W_error_sequence)
  apb_seq_item seq; // sequence handel seq 

  function new(string name = "apb_W_error_sequence");
    super.new(name);
  endfunction
  
    task body;
   repeat(1)begin 
    seq = apb_seq_item::type_id::create("seq");
  
    start_item(seq); // assign the data     
    if (!seq.randomize() with {
            paddr == 32'h0000_0040;
	    pwrite == 1'd1; // write 
	    
	    	  })
     `uvm_error("S_SEQ", "randomize failed");

    finish_item(seq);
   end 
   
  endtask
  
endclass
/// read error response ///////////
class apb_R_error_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils( apb_R_error_sequence)
  apb_seq_item seq; // sequence handel seq 

  function new(string name = "apb_R_error_sequence");
    super.new(name);
  endfunction
  
  task body;
   repeat(1)begin 
    seq = apb_seq_item::type_id::create("seq");
  
    start_item(seq); // assign the data     
    if (!seq.randomize() with {
            paddr == 32'h0000_0060;
	    pwrite == 1'd0; //READ
	    	  })
     `uvm_error("S_SEQ", "randomize failed");

    finish_item(seq);
   end 
   
  endtask
  
endclass
// write with read error response /////////
class apb_write_read_error_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils( apb_write_read_error_sequence)
  apb_seq_item seq; // sequence handel seq 
  int i;
  bit [31:0] readdr [$];

  function new(string name = "apb_write_read_error_sequence");
    super.new(name);
  endfunction
  
  task body;
  
  repeat(1) begin
      seq = apb_seq_item::type_id::create("seq"); 
    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 1;
	  paddr == 32'h40;
                    })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq); 
    readdr.push_back(seq.paddr);

    start_item(seq); // assign the data 
    if (!seq.randomize() with {
          pwrite == 0;
	  paddr == readdr[i];
                  })
      `uvm_error("S_SEQ", "randomize failed");
    finish_item(seq);
    
    end // for loop
   
  endtask
  
endclass
///////////
/*class apb_master_reset_sequence extends uvm_sequence #(apb_seq_item);
  `uvm_object_utils( apb_master_reset_sequence)
  apb_seq_item seq; // sequence handel seq 

  function new(string name = "apb_master_reset_sequence");
    super.new(name);
  endfunction
  
  task body;
   repeat(2)begin 
    seq = apb_seq_item::type_id::create("seq");
  
    start_item(seq);    
    if (!seq.randomize() with {
          pwrite == 1;
	 	  })
      `uvm_error("S_SEQ", "randomize failed");
     seq.preset = 0;
    repeat(2) begin
     @(posedge apb_master_vif.pclk);
    seq.preset = 1; 
    finish_item(seq);
   end 
   
  endtask
  
endclass */


class apb_environment extends uvm_env  ;
  
  apb_scoreboard scr ;
  apb_agent agn1  ;
  slave_agent agn2 ;
   my_coverage cov ;
  
  `uvm_component_utils(apb_environment)
  
  function new(string name="apb_scoreboard",uvm_component parent=null);
    super.new(name,parent);
   
  endfunction
  
   function void build_phase(uvm_phase phase);
    super.build_phase(phase);
     agn1=apb_agent::type_id::create("agn1",this);
     agn2=slave_agent::type_id::create("agn2",this);
     scr=apb_scoreboard::type_id::create("scr",this);
     cov= my_coverage::type_id::create("cov",this); 
  
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agn1.mon.analysis_port.connect(scr.imp_port);
    agn2.sl_mon.ap.connect(scr.slave_imp_port);
    
   agn1.mon.analysis_port.connect(cov.analysis_export); 
   agn2.sl_mon.slave_analysis_port.connect(cov.analysis_export); 
  endfunction
  
endclass

package apb_pkg;
 import uvm_pkg::*; 
  function automatic void set_agent_modes();
    string m, s;
    uvm_active_passive_enum m_mode;   // defaults
    uvm_active_passive_enum s_mode;

    if ($value$plusargs("MASTER=%s", m))
      m_mode = (m == "PASSIVE") ? UVM_PASSIVE : UVM_ACTIVE;
    if ($value$plusargs("SLAVE=%s", s))
      s_mode = (s == "PASSIVE") ? UVM_PASSIVE : UVM_ACTIVE;

   uvm_config_db#(uvm_active_passive_enum)::set(null, "uvm_test_top.env.mst_agent", "is_active", m_mode);
   uvm_config_db#(uvm_active_passive_enum)::set(null, "uvm_test_top.env.slv_agent",  "is_active", s_mode); 
 endfunction
  
endpackage

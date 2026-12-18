`include "uvm_macros.svh"
import uvm_pkg::*;


`include "top/apb_define.sv"
`include "top/apb_interface.sv"  
// agent package 
`include "top/apb_agent_package.sv"

// transaction 
`include "agents/apb_seq_item.sv"

// master sequencer
`include "agents/master/apb_master_sequencer.sv"
// master sequence 
`include "sequences/master/apb_base_sequence.sv"
// sequence files
`include "sequences/master/apb_master_write_sequence.sv"
`include "sequences/master/apb_master_read_sequence.sv"
`include "sequences/master/apb_master_write_read_sequence.sv"
`include "sequences/master/apb_master_strobe_sequence.sv"
`include "sequences/master/apb_master_pprot_sequence.sv"
`include "sequences/master/apb_master_write_error_sequence.sv"
`include "sequences/master/apb_master_read_error_sequence.sv"
`include "sequences/master/apb_master_write_read_error_sequence.sv"
`include "sequences/master/apb_master_write_write_read_read_sequence.sv"
`include "sequences/master/apb_master_write_reset_sequence.sv"



// master driver
`include "agents/master/apb_master_driver.sv"
// master moniotr
`include "agents/master/apb_master_monitor.sv"

// master agent
`include "agents/master/apb_master_agent.sv"

// salve sequencer 
`include "agents/slave/apb_slave_sequencer.sv"
// slave sequence 
`include "sequences/slave/apb_slave_sequence.sv"

// slave driver 
`include "agents/slave/apb_slave_driver.sv"
// slave monitor
`include "agents/slave/apb_slave_monitor.sv"
// slave agent 
`include "agents/slave/apb_slave_agent.sv"

// scoreboard 
`include "env/apb_scoreboard.sv"
// coverage 
`include "env/apb_coverage.sv"
// enviorment
`include "env/apb_enviornment.sv"
// test file 
`include "tests/apb_base_test.sv"
/// test case files /////////
`include "tests/apb_write_test.sv"
`include "tests/apb_read_test.sv"
`include "tests/apb_write_read_test.sv"
`include "tests/apb_master_wr_wr_re_re_test.sv"
`include "tests/apb_strobe_test.sv"
`include "tests/apb_pprot_test.sv"
`include "tests/apb_mid_reset_test.sv"
/// error test case ///
`include "tests/apb_write_error_test.sv"
`include "tests/apb_read_error_test.sv"
`include "tests/apb_write_read_error_test.sv"




 // module tb_top
`include "top/apb_top.sv" 


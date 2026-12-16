quit -sim

 #testcase  
 #set test_name "apb_write_test"
# set test_name "apb_read_test"
# set test_name "apb_write_read_test"
# set test_name "apb_strobe_test"
 #set test_name "apb_pprot_test"
  set test_name "apb_mid_reset_test"
 #mutiple_write_read testcase
 #set test_name "apb_write_write_read_read_test"
 #error_testcase
# set test_name "apb_write_error_test"
# set test_name "apb_read_error_test"
# set test_name "apb_write_read_error_test"

# wait_states 
#set mode "+define+with_wait_states"
set mode "+define+no_wait_states"

if {[file exists work]} { vdel -lib work -all }

vlib work
vmap work work

vlog -sv -mfcu +incdir+. $mode dut/apb4_slave_dut.sv
vlog -sv -mfcu +incdir+. $mode apb_all.sv

vdir -lib work

vsim -voptargs=+acc work.tb_top \
     +UVM_TESTNAME=$test_name \
     +UVM_VERBOSITY=UVM_MEDIUM \
     +MASTER=ACTIVE +SLAVE=PASSIVE\
     -sv_seed random \
     -l ${test_name}.log 


add wave -r /tb_top/*

run -all


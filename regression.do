# set the test case 
set test_list {
    apb_write_test
    apb_read_test
    apb_write_read_test
    apb_strobe_test
    apb_pprot_test
    apb_write_write_read_read_test
    apb_write_error_test
    apb_read_error_test
    apb_write_read_error
    apb_mid_reset_test 
   }

set mode {no_wait_states with_wait_states}
array set mode_define {
      no_wait_states   "+define+no_wait_states"
      with_wait_states "+define+with_wait_states"
}
set total_runs [expr {[llength $test_list] * [llength $mode]}]


file mkdir regression
file mkdir coverage_report

# uvm log checker 
proc check_uvm_result {logfile testname} {
     if {![file exists $logfile]} {
         echo "FAIL : $testname (log file not found)"
         return [list "FAIL" "N/A" "log missing"]
    }
    
    set fh [open $logfile r]
    set content [read $fh]
    close $fh

   set found_error 0
   set found_fatal 0
   set error_count -1
   set fatal_count -1
   set seed "unknown"

   foreach line [split $content "\n"] {

       if {[regexp -nocase {Sv_Seed\s*[:=]\s*(\d+)} $line match s]} {
            set seed $s
       }
       if {[regexp {UVM_ERROR\s*:\s*(\d+)} $line match count]} {
            set error_count $count
            set found_error 1
       }
       if {[regexp {UVM_FATAL\s*:\s*(\d+)} $line match count]} {
            set fatal_count $count
            set found_fatal 1
       }
     }    
    if {!$found_error || !$found_fatal} {
        echo "FAIL : $testname (simulation crashed or UVM summary missing | seed - $seed)"
        return [list "FAIL" $seed "crashed/no summary"]
      }
      if {$error_count == 0 && $fatal_count == 0} {
         echo "PASS : $testname (seed = $seed)"
         return [list "PASS" $seed ""]
      } else {echo "FAIL : $testname (UVM_ERROR=$error_count UVM_FATAL= $fatal_count | seed =$seed)"
            return [list "FAIL" $seed "ERR = $error_count FATAL=$fatal_count"]
      }
   }
    

# regersion loop
set pass_count 0
set fail_count 0
set fail_list {}

foreach m $mode {
   set define_arg $mode_define($m)

 echo "==================================="
 echo "compiling design & testbench ($define_arg)"
 echo "==================================="

 if {[file exists work]} { vdel -lib work -all }
 vlib work
 vmap work work
# dut and the all files included 
 vlog -work work -cover bsectf +fcover -sv -incr -mfcu $define_arg +incdir+dut dut/apb4_slave_dut.sv
 vlog -work work -cover bsectf +fcover -sv -incr -mfcu $define_arg +incdir+. apb_all.sv

foreach testname $test_list {
   set run_label "${testname}\[$m\]"
  echo "========================================="
  echo "RUNNIG TEST : $run_label"
  echo "========================================="

  set log_file "regression/${testname}_${m}.log"
  set ucdb_file "coverage_report/${testname}_${m}.ucdb"
 
  # run in  vsim 
  set sim_status [catch {
      exec vsim -c \
           -coverage \
           -cvgperinstance \
           work.tb_top \
           +UVM_TESTNAME=$testname \
           +UVM_VERBOSITY=UVM_MEDIUM \
           +MASTER=ACTIVE \
           +SLAVE=PASSIVE \
           -sv_seed random \
           -l $log_file \
           -do " coverage save -onexit $ucdb_file; run -all; quit -f"
  } sim_output]

  if {![file exists $log_file]} {
     echo "VSIM STATUP ERROR: $sim_output"
   }
 
  set res_info [check_uvm_result $log_file $run_label]
  set status   [lindex $res_info 0]
  set seed     [lindex $res_info 1]
  set reason   [lindex $res_info 2]

  if {$status eq "PASS"} {
      incr pass_count 
  } else { incr fail_count
         lappend fail_list "$run_label (seed = $seed, $reason)"
       }
  }
} 
# merge coverage database
echo "========================================="
echo "MERGING COVERAGE DATABASES"
echo "========================================="

set ucdb_files [glob -nocomplain coverage_report/*.ucdb]
set ucdb_files [lsearch -all -inline -not $ucdb_files "coverage_report/merged_cov.ucdb"]

if {[llength $ucdb_files] == 0} {
   echo "NO UCDB FILES FOUND TO MERGE"
} else {
  eval vcover merge coverage_report/merged_cov.ucdb $ucdb_files
echo "========================================="
echo "GENERTEING THE COVERAGE REPORT"
echo "========================================="

vcover report -details -html coverage_report/merged_cov.ucdb
}


#========================================
# FINAL REGRESSION SUMMARY
#========================================
echo "========================================="
echo " REGRESSION SUMMARY"
echo "========================================="
echo "TOTAL TESTS  : $total_runs"
echo "PASSED TESTS : $pass_count"
echo "FAILED TESTS : $fail_count"

if {$fail_count > 0} {
   echo "---------------------------------------"
   echo "FAILED TESTCASES:"
   foreach ft $fail_list {
       echo " -$ft"
   }
}
echo "======================================"
echo "REGRESSION COMPLETED"
echo "======================================"
quit -f


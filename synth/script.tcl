# NOTE (GitHub preparation): the two search paths below are absolute paths from the author's lab machine and are left
# unchanged. Edit hdl_search_path to point to this repository's rtl/ folder (and lib_search_path to your technology library
# folder) before running. No other line of this script was modified.

set_attribute lib_search_path /home/iiitdmk/Documents/harvard/foundary
set_attribute hdl_search_path /home/iiitdmk/Documents/harvard/harv
set_attribute library fast_vdd1v0_basicCells.lib

##read_hdl {gate_test.v nor_test.v}
read_hdl {top_module.v}

##read_lib "/root/cadence/library_45/45/fast_vdd1v0_basicCells.lib"
##read_hdl /root/semi_custom/test.v
##read_hdl /root/semi_custom/test1.v
##read_hdl /root/semi_custom/test2.v

elaborate top_module
current_design top_module

#read_sdc /home/basari/gate_testt/verilog/delay_constraints.g
set_attribute dont_use true [find /lib* -libcell SDFF*]

define_clock -name clk -period 10000 [get_ports clk]
external_delay -input 0 -clock clk [all_inputs]
external_delay -output 0 -clock clk [all_outputs]

syn_generic -effort medium

syn_map
syn_opt
gui_show
gui_report_timing
report_area
report_power

write_hdl > netlist.v 
write_sdc > constraint.sdc 

onerror {quit -f}
vlib work
vlog -work work Do_an.vo
vlog -work work Do_an.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.FA_12bit_PPL_vlg_vec_tst
vcd file -direction Do_an.msim.vcd
vcd add -internal FA_12bit_PPL_vlg_vec_tst/*
vcd add -internal FA_12bit_PPL_vlg_vec_tst/i1/*
add wave /*
run -all

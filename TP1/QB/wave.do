onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider top
add wave -noupdate -radix decimal /tb_top/clk_in_top
add wave -noupdate -radix decimal /tb_top/reset_in_top
add wave -noupdate -radix decimal /tb_top/start_in_top
add wave -noupdate -radix decimal /tb_top/A_in_top
add wave -noupdate -radix decimal /tb_top/resultat_out_top
add wave -noupdate -divider regD
add wave -noupdate -radix decimal /tb_top/UUT/regD_inst/loadA
add wave -noupdate -radix decimal /tb_top/UUT/regD_inst/ena
add wave -noupdate -radix decimal /tb_top/UUT/regD_inst/D_in
add wave -noupdate -radix decimal /tb_top/UUT/regD_inst/A
add wave -noupdate -radix decimal /tb_top/UUT/regD_inst/D_out
add wave -noupdate -radix binary /tb_top/UUT/regD_inst/D_MSB
add wave -noupdate -divider regR
add wave -noupdate -radix decimal /tb_top/UUT/regR_inst/initR
add wave -noupdate -radix decimal /tb_top/UUT/regR_inst/R_in
add wave -noupdate -radix decimal /tb_top/UUT/regR_inst/ena
add wave -noupdate -radix decimal /tb_top/UUT/regR_inst/R_shift
add wave -noupdate -radix decimal /tb_top/UUT/regR_inst/R0
add wave -noupdate -radix decimal /tb_top/UUT/regR_inst/R_out
add wave -noupdate -divider regZ
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/ena
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/R1
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/R0
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/done
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/initZ
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/Z_in
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/Z_shift
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/Z_out
add wave -noupdate -radix decimal /tb_top/UUT/regZ_inst/result
add wave -noupdate -divider add_sub
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/R_shift
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/D_MSB
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/Z_shift
add wave -noupdate -radix decimal /tb_top/UUT/regR_inst/initR
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/R0
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/R_new
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/R1
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/R_D
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/Z_ext
add wave -noupdate -radix decimal /tb_top/UUT/add_sub_inst/result
add wave -noupdate -divider UC
add wave -noupdate -radix decimal /tb_top/UUT/control_inst/start
add wave -noupdate -radix decimal /tb_top/UUT/control_inst/loadA
add wave -noupdate -radix decimal /tb_top/UUT/control_inst/initR
add wave -noupdate -radix decimal /tb_top/UUT/control_inst/initZ
add wave -noupdate -radix decimal /tb_top/UUT/control_inst/ena
add wave -noupdate -radix decimal /tb_top/UUT/control_inst/done
add wave -noupdate -radix decimal /tb_top/UUT/control_inst/next_i_count
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {210 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 67
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ms
update
WaveRestoreZoom {0 ns} {432 ns}

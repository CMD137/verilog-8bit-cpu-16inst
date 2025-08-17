transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/r0.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/r1.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/ram.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/z.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/top.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/pc.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/ir.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/dr.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/cpu.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/control.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/ar.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/alu.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/light_show.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/clk_div.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/CPU_Controller.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/qtsj.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/x.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/r2.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/r3.v}
vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1/rtl {D:/Program Files/altera/14.0/projects/CPUUUUUT1/rtl/y.v}

vlog -vlog01compat -work work +incdir+D:/Program\ Files/altera/14.0/projects/CPUUUUUT1 {D:/Program Files/altera/14.0/projects/CPUUUUUT1/TEST1.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cycloneive_ver -L rtl_work -L work -voptargs="+acc"  TEST1

add wave *
view structure
view signals
run -all

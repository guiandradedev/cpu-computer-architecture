transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -2008 -work work {C:/Temp/23012104/or_component.vhd}
vcom -2008 -work work {C:/Temp/23012104/not_component.vhd}
vcom -2008 -work work {C:/Temp/23012104/half_adder-1.vhd}
vcom -2008 -work work {C:/Temp/23012104/full_adder-1.vhd}
vcom -2008 -work work {C:/Temp/23012104/and_component.vhd}
vcom -2008 -work work {C:/Temp/23012104/display.vhd}
vcom -2008 -work work {C:/Temp/23012104/ula_package.vhd}
vcom -2008 -work work {C:/Temp/23012104/upper_component.vhd}
vcom -2008 -work work {C:/Temp/23012104/ULA.vhd}
vcom -2008 -work work {C:/Temp/23012104/somador_component.vhd}
vcom -2008 -work work {C:/Temp/23012104/equal_component.vhd}
vcom -2008 -work work {C:/Temp/23012104/below_component.vhd}

vcom -2008 -work work {C:/Temp/23012104/ULA_tb.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneive -L rtl_work -L work -voptargs="+acc"  ULA_tb

add wave *
view structure
view signals
run -all

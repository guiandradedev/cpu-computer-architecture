transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/or_component.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/not_component.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/and_component.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/half_adder-1.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/full_adder-1.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/ula_package.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/ULA.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/multiplicador_component.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/comparador_component.vhd}
vcom -2008 -work work {D:/Quartus/Projeto Arquitetura/somador_component.vhd}


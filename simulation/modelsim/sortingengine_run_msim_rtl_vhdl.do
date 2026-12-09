transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/HP 820 G3/Desktop/fpga-sorting-engine-main/fpga-sorting-engine-main/history_memory.vhd}
vcom -93 -work work {C:/Users/HP 820 G3/Desktop/fpga-sorting-engine-main/fpga-sorting-engine-main/seven_seg_decoder.vhd}
vcom -93 -work work {C:/Users/HP 820 G3/Desktop/fpga-sorting-engine-main/fpga-sorting-engine-main/button_debouncer.vhd}
vcom -93 -work work {C:/Users/HP 820 G3/Desktop/fpga-sorting-engine-main/fpga-sorting-engine-main/bubble_sorter.vhd}
vcom -93 -work work {C:/Users/HP 820 G3/Desktop/fpga-sorting-engine-main/fpga-sorting-engine-main/display_mux.vhd}
vcom -93 -work work {C:/Users/HP 820 G3/Desktop/fpga-sorting-engine-main/fpga-sorting-engine-main/sortingengine.vhd}

vcom -93 -work work {C:/Users/HP 820 G3/Desktop/fpga-sorting-engine-main/fpga-sorting-engine-main/tb_sortingengine.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneive -L rtl_work -L work -voptargs="+acc"  tb_sortingengine

add wave *
view structure
view signals
run -all

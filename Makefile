SRC = src/counter_fsm.v src/seven_seg_decoder.v tb/tb_counter_fsm.v

sim:
	@mkdir -p sim
	iverilog -Wall -o sim/counter.vvp $(SRC)
	vvp sim/counter.vvp

wave: sim
	gtkwave sim/tb_counter_fsm.vcd

clean:
	rm -rf sim

.PHONY: sim wave clean

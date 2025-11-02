export D_FF_VERIF ?= $(PWD)/../..

include $(D_FF_VERIF)/verification_ip/interface_packages/agent1/Makefile
include $(D_FF_VERIF)/verification_ip/environment_packages/Makefile

clean:
	rm -rf work

comp_dut:
	vlog ../rtl/dff.sv

comp_bench: comp_agent_pkg comp_env
	vlog ../tb/top_tb.sv

optimize:
	vopt +acc top_tb -o optimize_top_tb

compile: comp_dut comp_bench

all: clean compile optimize
	qrun -64 -gui -sv_seed 5 -onfinish stop -l run.log -f list.f -do "set iterationLimit 140000; set NoQuitOnFinish 1; onbreak {resume}; do wave.do; run -all;" -top top_tb 

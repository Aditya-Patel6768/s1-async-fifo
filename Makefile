IMAGE := rtl-toolchain:2026-12-06
DOCKER_RUN := docker run --rm -v "$(PWD):/workspace" -w /workspace $(IMAGE)

.PHONY: lint sim formal clean

lint:
	$(DOCKER_RUN) verilator --lint-only -Wall rtl/counter.sv

sim:
	$(DOCKER_RUN) make -C tb

formal:
	$(DOCKER_RUN) sby -f formal/counter.sby

clean:
	$(DOCKER_RUN) rm -rf tb/sim_build tb/__pycache__ tb/results.xml formal/counter

SCHED_MODULES ?= $(filter-out $(basename $(notdir $(AST))),$(basename $(notdir $(wildcard *.aps))))

.PHONY: all sched scala test ${BACKENDS}

%.sched: %.aps
	$(MAKE) -C .. $@

all: ${BACKENDS}

sched: $(addsuffix .sched,$(SCHED_MODULES))

include $(foreach backend,${BACKENDS},../${backend}/Makefile)

.DEFAULT_GOAL := $(if ${BACKENDS},test,all)

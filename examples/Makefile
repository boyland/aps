DEBUG_FLAGS = -DCOTo
APSSCHED=../bin/apssched
AST_DIRS=tiny simple grammar farrow-lv farrow-ubd nested-ubd balanced bigger fj type type-decl ntuple-lattice conditional standalone
BASE=$(subst $() $(),:,$(AST_DIRS)):../base

vpath %.aps $(AST_DIRS)

default: test

diff: test

sched scala test:
	+@status=0; for dir in $(AST_DIRS); do \
	  $(MAKE) -C $$dir $@ || status=1; \
	done; \
	exit $$status

%.sched: %.aps
	${APSSCHED} -C ${DEBUG_FLAGS} -p ${BASE} $*

%.scala: %.aps
	$(MAKE) -C $(dir $<) $(notdir $@)

%.debug: %.aps
	gdb --args "${APSSCHED}" "${DEBUG_FLAGS}" "-p" "${BASE}" "$*"

.PHONY: default diff sched scala test %.sched

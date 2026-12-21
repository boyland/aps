.DEFAULT_GOAL := all
APSTOP = ../..
AST ?= $(error Invoke the Scala build through the example Makefile)
APS ?= $@.aps
SCALAC = scalac -J-Xmx4g
SCALA_RUNNER = scala
JVMFLAGS = -J-Xss64m -J-Xmx16g
APSLIB = ${APSTOP}/lib/aps-library.jar
SCALABISON = ${HOME}/git/scala-bison/scala-bison-2.13.jar
SCALAFLEX = ${HOME}/Documents/Courses/sp26-cs654/etc/JFlex.jar
APS2SCALA = ${APSTOP}/bin/aps2scala
AST_DIRS := $(sort $(patsubst %/,%,$(dir $(wildcard ../*/*.aps))))
APSPATH = $(subst $() $(),:,$(abspath ${AST_DIRS} ${APSTOP}/base))
APS2SCALAFLAGS = -p ${APSPATH} -G
EVALUATOR ?= DYNAMIC

OUTPUT_DYNAMIC = dynamic
OUTPUT_STATIC = static
OUTPUT_FARROW = farrow
OUTPUT_SCC = scc
ifeq (${OUTPUT_${EVALUATOR}},)
$(error Unknown EVALUATOR '${EVALUATOR}'; expected DYNAMIC, STATIC, FARROW or SCC)
endif

OUT = ../scala/${OUTPUT_${EVALUATOR}}
FLAGS_STATIC = -S -C
FLAGS_FARROW = -F
FLAGS_SCC = -C
EVALUATOR_FLAGS = ${FLAGS_${EVALUATOR}}
TREE_MODULES := $(basename ${AST})

vpath %.aps ${AST_DIRS}
vpath %.scala scala

include scala/scala.mk

define validate-run
$(if $(strip ${APS}),,$(error $@: APS must specify an .aps input))
$(if $(filter-out %.aps,${APS}),$(error $@: APS must contain only .aps inputs))
$(if $(strip ${SCALA}),,$(error $@: SCALA must specify a .scala input))
$(if $(filter-out %.scala,${SCALA}),$(error $@: SCALA must contain only .scala inputs))
$(if $(filter 1,$(words ${MAIN})),,$(error $@: MAIN must specify one main object))
$(if $(strip ${EVALUATORS}),,$(error $@: EVALUATORS must specify evaluators))
$(if $(filter-out DYNAMIC STATIC FARROW SCC,${EVALUATORS}),$(error $@: unknown EVALUATORS: ${EVALUATORS}))
endef

TEST_RUNS ?= ${RUNS}
ifneq ($(filter-out ${RUNS},${TEST_RUNS}),)
$(error Unknown TEST_RUNS: $(filter-out ${RUNS},${TEST_RUNS}))
endif
TEST_PROGRAMS ?= programs/*
TEST_INPUTS = $(foreach pattern,$(TEST_PROGRAMS),$(or $(wildcard $(pattern)),$(error No program files found for: $(pattern))))
RUN_CLASSES = $(addsuffix .class,${RUNS})
RUN_TARGETS = $(addsuffix .run,${RUNS})
TEST_TARGETS = $(addsuffix .test,${RUNS})
BUILD_NAMES = $(sort ${RUNS} $(basename $(filter %.aps,${AST} ${SHARED_SOURCES} $(wildcard *.aps))))

MODULE_CONFIG ?= Makefile scala/scala.mk
BUILD_CONFIG = ../scala/Makefile ../common.mk ${MODULE_CONFIG}

.PHONY: ${RUN_CLASSES} ${RUN_TARGETS} ${TEST_TARGETS}

${RUN_CLASSES}: %.class: %

${RUN_TARGETS}: RUN_ACTION = execute

${TEST_TARGETS}: RUN_ACTION = diff

${RUN_TARGETS} ${TEST_TARGETS}:
	+RUN_ACTION=${RUN_ACTION} $(MAKE) $(basename $@)

BUILD_DIR = ${OUT}/${BUILD_NAME}
BUILD_SOURCES = $(sort ${AST} ${SHARED_SOURCES} ${INPUT_APS} ${INPUT_SCALA})
BUILD_APS = $(filter %.aps,${BUILD_SOURCES})
BUILD_HANDCODE = $(filter %.scala,${BUILD_SOURCES})
BUILD_SCALA = $(addprefix ${BUILD_DIR}/,$(BUILD_APS:.aps=.scala))

PARSER_FILES = $(addprefix ${PARSER_BASENAME},Scanner.scala Parser.scala Tokens.scala)
PARSER_SCALA = $(if ${PARSER_BASENAME},$(addprefix ${BUILD_DIR}/,${PARSER_FILES}))
PARSER_BASE = $(addsuffix ParserBase.scala,${PARSER_BASENAME})

.PHONY: build execute generate

$(if $(filter build execute generate,${MAKECMDGOALS}),$(if $(strip ${BUILD_NAME}),,$(error BUILD_NAME must specify a run)))

build: ${BUILD_DIR}/.compiled
	@test -f "${BUILD_DIR}/${MAIN_CLASS}.class" || \
	  { echo "Missing main class ${MAIN_CLASS} in ${BUILD_DIR}" >&2; exit 1; }

execute: build
	${SCALA_RUNNER} ${JVMFLAGS} -cp ${BUILD_DIR}:$(abspath ${APSLIB}) ${MAIN_CLASS} ${ARGS}

generate: ${BUILD_SCALA}

${BUILD_DIR}/.compiled: ${BUILD_SCALA} ${BUILD_HANDCODE} \
	${PARSER_SCALA} ${PARSER_BASE} ${APSLIB} ${BUILD_CONFIG}
	mkdir -p $(@D)
	find "$(@D)" -maxdepth 1 -type f -name '*.class' -delete
	${SCALAC} -cp $(abspath ${APSLIB}) -d $(@D) $(filter %.scala,$^)
	@touch $@

${BUILD_DIR}/%.scala: %.aps ${BUILD_APS} ${APS2SCALA} ${BUILD_CONFIG}
	mkdir -p $(@D)
	cd $(@D) && $(abspath ${APS2SCALA}) ${APS2SCALAFLAGS} \
	  $(if $(filter $*,${TREE_MODULES}),,${EVALUATOR_FLAGS}) $*

${BUILD_DIR}/%.lex: ${LEXER} %.lex.scala ${BUILD_CONFIG}
	mkdir -p $(@D)
	cat $(filter %.lex.scala,$^) $(filter %.lex,$^) > $@

${BUILD_DIR}/%.y: ${PARSER} %.y.scala ${BUILD_CONFIG}
	mkdir -p $(@D)
	cat $(filter %.y,$^) $(filter %.y.scala,$^) > $@

${BUILD_DIR}/%Scanner.scala: ${BUILD_DIR}/%.lex ${SCALAFLEX}
	cd $(@D) && java -jar $(abspath ${SCALAFLEX}) --scala $(notdir $<)

${BUILD_DIR}/%Parser.scala ${BUILD_DIR}/%Tokens.scala &: ${BUILD_DIR}/%.y ${SCALABISON}
	cd $(@D) && bison -v $(notdir $<)
	rm $(basename $<).tab.c
	cd $(@D) && ${SCALA_RUNNER} -classpath $(abspath ${SCALABISON}) \
	  edu.uwm.cs.scalabison.RunGenerator $(notdir $<)

.PHONY: all clean run test ${RUNS}
.DELETE_ON_ERROR:
.SECONDARY:

all scala: ${RUNS}

RUN_ACTION ?= build

${RUNS}:
	$(validate-run)
	+RUN_ACTION=build $(MAKE) BUILD_NAME='$@' \
	  INPUT_APS='${APS}' INPUT_SCALA='${SCALA}' MAIN_CLASS='${MAIN}' \
	  INPUT_EVALUATORS='${EVALUATORS}' \
	  ${RUN_ACTION}

.PHONY: diff
ifeq (${BUILD_NAME},)
diff: test
else
RESULT_TARGETS = $(addprefix results-,${INPUT_EVALUATORS})
RESULT_FILES = $(addprefix ${BUILD_DIR}/results/,$(addsuffix .result,$(wildcard ${TEST_PROGRAMS})))
REFERENCE_DIR = ../scala/${OUTPUT_$(firstword ${INPUT_EVALUATORS})}/${BUILD_NAME}

.PHONY: results ${RESULT_TARGETS} FORCE
${RESULT_TARGETS}: results-%:
	+$(MAKE) EVALUATOR=$* results

results: ${RESULT_FILES}
	$(if $(strip ${TEST_INPUTS}),,$(error No test programs selected))

${BUILD_DIR}/results/%.log: % FORCE | build
	mkdir -p $(@D)
	rm -f "$(@:.log=.result)"
	@${SCALA_RUNNER} ${JVMFLAGS} -cp ${BUILD_DIR}:$(abspath ${APSLIB}) \
	  ${MAIN_CLASS} "$<" > "$@" 2>&1 || { cat "$@"; exit 1; }

${BUILD_DIR}/results/%.result: ${BUILD_DIR}/results/%.log
	sed -n '/^Results:$$/,$$p' "$<" > "$@"
	@test -s "$@" || { echo "No Results: output in $<" >&2; cat "$<"; exit 1; }

diff: ${RESULT_TARGETS}
	$(if $(strip ${INPUT_EVALUATORS}),,$(error INPUT_EVALUATORS must specify evaluators))
	@set -e; \
	for program in $(foreach input,${TEST_INPUTS},'${input}'); do \
	  $(foreach evaluator,$(wordlist 2,$(words ${INPUT_EVALUATORS}),${INPUT_EVALUATORS}), \
	    diff -u "${REFERENCE_DIR}/results/$$program.result" \
	      "../scala/${OUTPUT_${evaluator}}/${BUILD_NAME}/results/$$program.result";) \
	  echo "PASS: ${BUILD_NAME} ($$program): ${INPUT_EVALUATORS}"; \
	done
endif

test: $(addsuffix .test,${TEST_RUNS})

run: ${RUN_TARGETS}

%.scala: %.aps
	+$(MAKE) BUILD_NAME='$*' INPUT_APS='$*.aps' generate

clean:
	rm -rf $(foreach output,dynamic static farrow scc,$(addprefix ../scala/$(output)/,${BUILD_NAMES}))

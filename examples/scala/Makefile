APSTOP= ../..
SCALAC= scalac -J-Xmx4g
SCALA= scala
SCALAV= 2.13
JVMFLAGS= -J-Xss64m -J-Xmx16g 
APSLIB = ${APSTOP}/lib/aps-library.jar
SCALAFLEX= ${APSTOP}/lib/JFlex+scala.jar
SCALABISON= ${APSTOP}/lib/scala-bison.jar
SCALAFLAGS= -cp .:${OUT}:${APSLIB}
SCALACFLAGS= ${SCALAFLAGS} -d ${OUT}
APS2SCALA = ${APSTOP}/bin/aps2scala
APS2SCALAFLAGS = -p ..:${APSTOP}/base -G
SCALABISON= ${HOME}/git/scala-bison/scala-bison-2.13.jar
SCALAFLEX= ${HOME}/Documents/Courses/sp26-cs654/etc/JFlex.jar

EVALUATOR ?= DYNAMIC

ifeq (${EVALUATOR},STATIC)
IMPL_SUFFIX = .static.scala
else ifeq (${EVALUATOR},SYNTH)
IMPL_SUFFIX = .synth.scala
else ifeq (${EVALUATOR},FARROW)
IMPL_SUFFIX = .farrow.scala
else
IMPL_SUFFIX = .scala
endif

OUT_BASE = obj
OUT = ${OUT_BASE}/${EVALUATOR}
$(shell mkdir -p ${OUT})

AST_TREE_SCALAGEN = simple.scala bigger.scala tiny.scala grammar.scala \
	farrow-lv-tree.scala farrow-ubd-tree.scala
EVALUATOR_EXAMPLES = classic-binding first follow nullable test-coll \
	test-use-coll test-cycle test-fields use-global broad-fiber-cycle \
	below-fiber-cycle below-single-fiber-cycle local-fiber-cycle nested-cycles \
	farrow-lv farrow-ubd farrow-ubd-fiber nested-ubd nested-ubd-fiber simple-snc \
	simple-binding simple-binding1 simple-binding2 simple-binding3 bigger-binding test-for \
	simple-snc-fiber test-circular-fields test-for-contributions \
	test-collection-combiner test-case-sequence-fallback test-function-field
SCALAGEN = ${AST_TREE_SCALAGEN} \
	$(foreach example,${EVALUATOR_EXAMPLES},$(example).scala $(example).static.scala $(example).synth.scala $(example).farrow.scala)


MISCGEN = SimpleParser.scala SimpleScanner.scala BiggerParser.scala BiggerScanner.scala \
	GrammarTokens.scala SimpleTokens.scala BiggerTokens.scala GrammarScanner.scala GrammarParser.scala \
	FarrowLvTokens.scala FarrowLvScanner.scala FarrowLvParser.scala \
	FarrowUbdTokens.scala FarrowUbdScanner.scala FarrowUbdParser.scala \
	NestedUbdTokens.scala NestedUbdScanner.scala NestedUbdParser.scala \
	*.output *.lex *.y *.scala~

.PHONY: all clean phony_explicit

# keep generated .scala
.SECONDARY:

all : ${OUT}/grammar_implicit.class ${OUT}/simple_implicit.class ${OUT}/classic_binding_implicit.class ${OUT}/Classic.class
all : ${OUT}/GrammarScanner.class ${OUT}/GrammarTokens.class ${OUT}/SimpleScanner.class ${OUT}/SimpleTokens.class
all : ${OUT}/GrammarParserBase.class ${OUT}/GrammarParser.class ${OUT}/SimpleParserBase.class ${OUT}/SimpleParser.class
all : ${OUT}/BiggerParserBase.class ${OUT}/BiggerParser.class ${OUT}/BiggerBindingDriver.class
all : ${OUT}/test_coll_implicit.class ${OUT}/TestCollDriver.class
all : ${OUT}/test_cycle_implicit.class ${OUT}/TestCycleDriver.class
all : ${OUT}/test_use_coll_implicit.class ${OUT}/TestUseCollDriver.class
all : ${OUT}/grammar_implicit.class ${OUT}/FirstDriver.class ${OUT}/FollowDriver.class ${OUT}/NullableDriver.class
all : ${OUT}/FarrowLv_implicit.class ${OUT}/FarrowLvDriver.class
all : ${OUT}/FarrowUbd_implicit.class ${OUT}/FarrowUbdDriver.class
all : ${OUT}/FarrowUbdFiber_implicit.class ${OUT}/FarrowUbdFiberDriver.class
all : ${OUT}/NestedUbd_implicit.class ${OUT}/NestedUbdDriver.class
all : ${OUT}/NestedUbdFiber_implicit.class ${OUT}/NestedUbdFiberDriver.class
all : ${OUT}/nested_cycles_implicit.class ${OUT}/NestedCyclesDriver.class
all : ${OUT}/broad_fiber_cycle_implicit.class ${OUT}/BroadFiberCycleDriver.class
all : ${OUT}/below_fiber_cycle_implicit.class ${OUT}/BelowFiberCycleDriver.class
all : ${OUT}/below_single_fiber_cycle_implicit.class ${OUT}/BelowSingleFiberCycleDriver.class
all : ${OUT}/local_fiber_cycle_implicit.class ${OUT}/LocalFiberCycleDriver.class
all : ${OUT}/test_fields_implicit.class ${OUT}/TestFieldsDriver.class
all : ${OUT}/simple_snc_implicit.class ${OUT}/SimpleSncDriver.class
all : ${OUT}/simple_binding_implicit.class ${OUT}/SimpleBindingDriver.class
all : SimpleBinding1Driver.class SimpleBinding2Driver.class SimpleBinding3Driver.class
all : ${OUT}/simple_snc_fiber_implicit.class ${OUT}/SimpleSncFiberDriver.class
all : ${OUT}/test_circular_fields_implicit.class ${OUT}/TestCircularFieldsDriver.class
all : ${OUT}/test_for_contributions_implicit.class ${OUT}/TestForContributionsDriver.class
all : ${OUT}/test_collection_combiner_implicit.class ${OUT}/TestCollectionCombinerDriver.class
all : ${OUT}/test_case_sequence_fallback_implicit.class ${OUT}/TestCaseSequenceFallbackDriver.class
all : ${OUT}/test_function_field_implicit.class ${OUT}/TestFunctionFieldDriver.class

.PHONY: run

run: Classic.run TestCollDriver.run TestCycleDriver.run NestedCyclesDriver.run

phony_explicit:

%.static.scala : ../%.aps ${APS2SCALA}
	${APS2SCALA} ${APS2SCALAFLAGS} -S -C $*
	cp $*.scala $@

%.farrow.scala : ../%.aps ${APS2SCALA}
	${APS2SCALA} ${APS2SCALAFLAGS} -F $*
	cp $*.scala $@

%.synth.scala : ../%.aps ${APS2SCALA}
	${APS2SCALA} ${APS2SCALAFLAGS} -A $*
	cp $*.scala $@

%.scala : ../%.aps ${APS2SCALA}
	${APS2SCALA} ${APS2SCALAFLAGS} $*

${OUT}/%_implicit.class : %.scala
	${SCALAC} ${SCALACFLAGS} $*.scala
	@touch $@

%.class : ${OUT}/%.class ;

FarrowUbd.lex : ../farrow-ubd.lex FarrowUbd.lex.scala
	cat FarrowUbd.lex.scala ../farrow-ubd.lex > $@

FarrowUbdScanner.scala : FarrowUbd.lex
	java -jar ${SCALAFLEX} --scala $<

FarrowUbd.y : ../farrow-ubd.y FarrowUbd.y.scala
	cat $< FarrowUbd.y.scala > $@

FarrowUbdParser.scala FarrowUbdTokens.scala : FarrowUbd.y ${SCALABISON}
	bison -v FarrowUbd.y
	rm FarrowUbd.tab.c
	${SCALA} -classpath ${SCALABISON} edu.uwm.cs.scalabison.RunGenerator FarrowUbd.y

${OUT}/FarrowUbdScanner.class : FarrowUbdScanner.scala ${OUT}/FarrowUbdTokens.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowUbdParser.class : FarrowUbdParser.scala ${OUT}/FarrowUbdScanner.class ${OUT}/FarrowUbdParserBase.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowUbdParserBase.class : FarrowUbdParserBase.scala ${OUT}/FarrowUbd_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowUbdTokens.class : FarrowUbdTokens.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowUbd_implicit.class : farrow-ubd-tree.scala farrow-ubd${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $^
	@touch $@

${OUT}/FarrowUbdFiber_implicit.class : farrow-ubd-tree.scala farrow-ubd-fiber${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $^
	@touch $@

${OUT}/FarrowUbdDriver.class : ${OUT}/FarrowUbd_implicit.class ${OUT}/FarrowUbdParser.class
	${SCALAC} ${SCALACFLAGS} farrow-ubd-driver.scala

${OUT}/FarrowUbdFiberDriver.class : ${OUT}/FarrowUbdFiber_implicit.class ${OUT}/FarrowUbdParser.class
	${SCALAC} ${SCALACFLAGS} farrow-ubd-fiber-driver.scala

NestedUbd.lex : ../nested-ubd.lex NestedUbd.lex.scala
	cat NestedUbd.lex.scala ../nested-ubd.lex > $@

NestedUbdScanner.scala : NestedUbd.lex
	java -jar ${SCALAFLEX} --scala $<

NestedUbd.y : ../nested-ubd.y NestedUbd.y.scala
	cat $< NestedUbd.y.scala > $@

NestedUbdParser.scala NestedUbdTokens.scala : NestedUbd.y ${SCALABISON}
	bison -v NestedUbd.y
	rm NestedUbd.tab.c
	${SCALA} -classpath ${SCALABISON} edu.uwm.cs.scalabison.RunGenerator NestedUbd.y

${OUT}/NestedUbdScanner.class : NestedUbdScanner.scala ${OUT}/NestedUbdTokens.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/NestedUbdParser.class : NestedUbdParser.scala ${OUT}/NestedUbdScanner.class ${OUT}/NestedUbdParserBase.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/NestedUbdParserBase.class : NestedUbdParserBase.scala ${OUT}/NestedUbd_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/NestedUbdTokens.class : NestedUbdTokens.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/NestedUbd_implicit.class : nested-ubd-tree.scala nested-ubd${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $^
	@touch $@

${OUT}/NestedUbdDriver.class : ${OUT}/NestedUbd_implicit.class ${OUT}/NestedUbdParser.class
	${SCALAC} ${SCALACFLAGS} nested-ubd-driver.scala

${OUT}/NestedUbdFiber_implicit.class : nested-ubd-tree.scala nested-ubd-fiber${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $^
	@touch $@

${OUT}/NestedUbdFiberDriver.class : ${OUT}/NestedUbdFiber_implicit.class ${OUT}/NestedUbdParser.class
	${SCALAC} ${SCALACFLAGS} nested-ubd-fiber-driver.scala

FarrowLv.lex : ../farrow-lv.lex FarrowLv.lex.scala
	cat FarrowLv.lex.scala ../farrow-lv.lex > $@

FarrowLvScanner.scala : FarrowLv.lex
	java -jar ${SCALAFLEX} --scala $<

FarrowLv.y : ../farrow-lv.y FarrowLv.y.scala
	cat $< FarrowLv.y.scala > $@

FarrowLvParser.scala FarrowLvTokens.scala : FarrowLv.y ${SCALABISON}
	bison -v FarrowLv.y
	rm FarrowLv.tab.c
	${SCALA} -classpath ${SCALABISON} edu.uwm.cs.scalabison.RunGenerator FarrowLv.y

${OUT}/FarrowLvScanner.class : FarrowLvScanner.scala ${OUT}/FarrowLvTokens.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowLvParser.class : FarrowLvParser.scala ${OUT}/FarrowLvScanner.class ${OUT}/FarrowLvParserBase.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowLvParserBase.class : FarrowLvParserBase.scala ${OUT}/FarrowLv_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowLvTokens.class : FarrowLvTokens.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/FarrowLv_implicit.class : farrow-lv-tree.scala farrow-lv${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $^
	@touch $@

${OUT}/FarrowLvDriver.class : ${OUT}/FarrowLv_implicit.class ${OUT}/FarrowLvParser.class
	${SCALAC} ${SCALACFLAGS} farrow-lv-driver.scala

Grammar.lex : ../grammar.lex Grammar.lex.scala
	cat Grammar.lex.scala ../grammar.lex > $@

GrammarScanner.scala : Grammar.lex
	java -jar ${SCALAFLEX} --scala $<

Grammar.y : ../grammar.y Grammar.y.scala
	cat $< Grammar.y.scala > $@

GrammarParser.scala GrammarTokens.scala : Grammar.y ${SCALABISON}
	bison -v Grammar.y
	rm Grammar.tab.c
	${SCALA} -classpath ${SCALABISON} edu.uwm.cs.scalabison.RunGenerator Grammar.y

${OUT}/GrammarScanner.class : GrammarScanner.scala ${OUT}/GrammarTokens.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/GrammarParser.class : GrammarParser.scala ${OUT}/GrammarScanner.class ${OUT}/GrammarParserBase.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/GrammarParserBase.class : GrammarParserBase.scala ${OUT}/grammar_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/GrammarTokens.class : GrammarTokens.scala
	${SCALAC} ${SCALACFLAGS} $<

Simple.lex : ../simple.lex Simple.lex.scala
	cat Simple.lex.scala ../simple.lex > $@

SimpleScanner.scala : Simple.lex
	java -jar ${SCALAFLEX} --scala $<

Simple.y : ../simple.y Simple.y.scala
	cat $< Simple.y.scala > $@

SimpleParser.scala SimpleTokens.scala : Simple.y ${SCALABISON}
	bison -v Simple.y
	rm Simple.tab.c
	${SCALA} -classpath ${SCALABISON} edu.uwm.cs.scalabison.RunGenerator Simple.y

${OUT}/SimpleScanner.class : SimpleScanner.scala ${OUT}/SimpleTokens.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/SimpleParser.class : SimpleParser.scala ${OUT}/SimpleParserBase.class ${OUT}/SimpleScanner.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/SimpleParserBase.class : SimpleParserBase.scala ${OUT}/simple_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/SimpleTokens.class : SimpleTokens.scala
	${SCALAC} ${SCALACFLAGS} $<

Bigger.lex : ../bigger.lex Bigger.lex.scala
	cat Bigger.lex.scala ../bigger.lex > $@

BiggerScanner.scala : Bigger.lex
	java -jar ${SCALAFLEX} --scala $<

Bigger.y : ../bigger.y Bigger.y.scala
	cat $< Bigger.y.scala > $@

BiggerParser.scala BiggerTokens.scala : Bigger.y ${SCALABISON}
	bison -v Bigger.y
	rm Bigger.tab.c
	${SCALA} -classpath ${SCALABISON} edu.uwm.cs.scalabison.RunGenerator Bigger.y

${OUT}/BiggerScanner.class : BiggerScanner.scala ${OUT}/BiggerTokens.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/BiggerParser.class : BiggerParser.scala ${OUT}/BiggerParserBase.class ${OUT}/BiggerScanner.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/BiggerParserBase.class : BiggerParserBase.scala ${OUT}/bigger_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/BiggerTokens.class : BiggerTokens.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/bigger_binding_implicit.class : bigger-binding${IMPL_SUFFIX} ${OUT}/bigger_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/BiggerBindingDriver.class : ${OUT}/bigger_binding_implicit.class ${OUT}/BiggerParser.class bigger-binding-driver.scala
	${SCALAC} ${SCALACFLAGS} bigger-binding-driver.scala

${OUT}/nested-cycles.class: nested-cycles${IMPL_SUFFIX} ${OUT}/simple_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

.PHONY: ${OUT}/nested_cycles_implicit.class
${OUT}/nested_cycles_implicit.class : ${OUT}/nested-cycles.class ${OUT}/simple_implicit.class ;

${OUT}/NestedCyclesDriver.class: ${OUT}/nested_cycles_implicit.class ${OUT}/SimpleParser.class
	${SCALAC} ${SCALACFLAGS} nested-cycles-driver.scala

${OUT}/classic_binding_implicit.class : classic-binding${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/Classic.class : classic-driver.scala ${OUT}/SimpleParser.class
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/Classic.class   ${OUT}/classic_binding_implicit.class : ${OUT}/simple_implicit.class
${OUT}/Classic.class : ${OUT}/classic_binding_implicit.class

${OUT}/test_coll_implicit.class : test-coll${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/test_use_coll_implicit.class : test-use-coll${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestCollDriver.class : ${OUT}/test_coll_implicit.class ${OUT}/TinyParser.class test-coll-driver.scala
	${SCALAC} ${SCALACFLAGS}  test-coll-driver.scala

${OUT}/test_fields_implicit.class : test-fields${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestFieldsDriver.class : ${OUT}/test_fields_implicit.class ${OUT}/TinyParser.class test-fields-driver.scala
	${SCALAC} ${SCALACFLAGS}  test-fields-driver.scala

${OUT}/TestUseCollDriver.class : ${OUT}/test_use_coll_implicit.class ${OUT}/TinyParser.class test-use-coll-driver.scala ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS}  test-use-coll-driver.scala

${OUT}/test_cycle_implicit.class : test-cycle${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestCycleDriver.class : ${OUT}/test_cycle_implicit.class ${OUT}/TinyParser.class test-cycle-driver.scala
	${SCALAC} ${SCALACFLAGS}  test-cycle-driver.scala

${OUT}/grammar_implicit.class : grammar.scala first${IMPL_SUFFIX} follow${IMPL_SUFFIX} nullable${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $^
	@touch $@

${OUT}/FirstDriver.class : first-driver.scala ${OUT}/grammar_implicit.class ${OUT}/GrammarParser.class
	${SCALAC} ${SCALACFLAGS} first-driver.scala

${OUT}/FollowDriver.class : follow-driver.scala ${OUT}/grammar_implicit.class ${OUT}/GrammarParser.class
	${SCALAC} ${SCALACFLAGS} follow-driver.scala

${OUT}/NullableDriver.class : nullable-driver.scala ${OUT}/grammar_implicit.class ${OUT}/GrammarParser.class
	${SCALAC} ${SCALACFLAGS} nullable-driver.scala

${OUT}/TinyParser.class : tiny-parser.handcode.scala ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} tiny-parser.handcode.scala

${OUT}/use_global_implicit.class : use-global${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/UseGlobal.class : ${OUT}/use_global_implicit.class ${OUT}/TinyParser.class
${OUT}/UseGlobal.class : use-global-driver.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/broad_fiber_cycle_implicit.class : ${OUT}/tiny_implicit.class
${OUT}/broad_fiber_cycle_implicit.class : broad-fiber-cycle${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/BroadFiberCycleDriver.class : ${OUT}/broad_fiber_cycle_implicit.class ${OUT}/tiny_implicit.class ${OUT}/TinyParser.class
${OUT}/BroadFiberCycleDriver.class : broad-fiber-cycle-driver.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/below_fiber_cycle_implicit.class : ${OUT}/tiny_implicit.class
${OUT}/below_fiber_cycle_implicit.class : below-fiber-cycle${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/BelowFiberCycleDriver.class : ${OUT}/below_fiber_cycle_implicit.class ${OUT}/tiny_implicit.class ${OUT}/TinyParser.class
${OUT}/BelowFiberCycleDriver.class : below-fiber-cycle-driver.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/below_single_fiber_cycle_implicit.class : ${OUT}/tiny_implicit.class
${OUT}/below_single_fiber_cycle_implicit.class : below-single-fiber-cycle${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/BelowSingleFiberCycleDriver.class : ${OUT}/below_single_fiber_cycle_implicit.class ${OUT}/tiny_implicit.class ${OUT}/TinyParser.class
${OUT}/BelowSingleFiberCycleDriver.class : below-single-fiber-cycle-driver.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/local_fiber_cycle_implicit.class : ${OUT}/tiny_implicit.class
${OUT}/local_fiber_cycle_implicit.class : local-fiber-cycle${IMPL_SUFFIX}
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/LocalFiberCycleDriver.class : ${OUT}/local_fiber_cycle_implicit.class ${OUT}/tiny_implicit.class ${OUT}/TinyParser.class
${OUT}/LocalFiberCycleDriver.class : local-fiber-cycle-driver.scala
	${SCALAC} ${SCALACFLAGS} $<

${OUT}/simple-snc.class: simple-snc${IMPL_SUFFIX} ${OUT}/simple_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

.PHONY: ${OUT}/simple_snc_implicit.class
${OUT}/simple_snc_implicit.class : ${OUT}/simple-snc.class ${OUT}/simple_implicit.class ;

${OUT}/simple-snc-fiber.class: simple-snc-fiber${IMPL_SUFFIX} ${OUT}/simple_implicit.class
	${SCALAC} ${SCALACFLAGS} $<

.PHONY: ${OUT}/simple_snc_fiber_implicit.class
${OUT}/simple_snc_fiber_implicit.class : ${OUT}/simple-snc-fiber.class ${OUT}/simple_implicit.class ;

${OUT}/SimpleSncDriver.class: ${OUT}/simple_snc_implicit.class ${OUT}/SimpleParser.class
	${SCALAC} ${SCALACFLAGS} simple-snc-driver.scala

${OUT}/simple_binding_implicit.class : simple-binding${IMPL_SUFFIX} ${OUT}/simple_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/SimpleBindingDriver.class : ${OUT}/simple_binding_implicit.class ${OUT}/SimpleParser.class simple-binding-driver.scala
	${SCALAC} -cp ${OUT}:.:${APSLIB} -d ${OUT} simple-binding-driver.scala

.PHONY: SimpleBinding1Driver.class SimpleBinding2Driver.class SimpleBinding3Driver.class

SimpleBinding1Driver.class : ${OUT}/simple-binding1/SimpleBindingDriver.class ;

${OUT}/simple-binding1/SimpleBindingDriver.class : simple.scala simple-binding1${IMPL_SUFFIX} simple-binding-driver.scala ${OUT}/SimpleParser.class
	rm -rf ${OUT}/simple-binding1
	mkdir -p ${OUT}/simple-binding1
	${SCALAC} -cp ${OUT}/simple-binding1:${OUT}:.:${APSLIB} -d ${OUT}/simple-binding1 simple.scala simple-binding1${IMPL_SUFFIX} simple-binding-driver.scala

SimpleBinding2Driver.class : ${OUT}/simple-binding2/SimpleBindingDriver.class ;

${OUT}/simple-binding2/SimpleBindingDriver.class : simple.scala simple-binding2${IMPL_SUFFIX} simple-binding-driver.scala ${OUT}/SimpleParser.class
	rm -rf ${OUT}/simple-binding2
	mkdir -p ${OUT}/simple-binding2
	${SCALAC} -cp ${OUT}/simple-binding2:${OUT}:.:${APSLIB} -d ${OUT}/simple-binding2 simple.scala simple-binding2${IMPL_SUFFIX} simple-binding-driver.scala

SimpleBinding3Driver.class : ${OUT}/simple-binding3/SimpleBindingDriver.class ;

${OUT}/simple-binding3/SimpleBindingDriver.class : simple.scala simple-binding3${IMPL_SUFFIX} simple-binding-driver.scala ${OUT}/SimpleParser.class
	rm -rf ${OUT}/simple-binding3
	mkdir -p ${OUT}/simple-binding3
	${SCALAC} -cp ${OUT}/simple-binding3:${OUT}:.:${APSLIB} -d ${OUT}/simple-binding3 simple.scala simple-binding3${IMPL_SUFFIX} simple-binding-driver.scala

${OUT}/test_for_implicit.class : test-for${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestForDriver.class : ${OUT}/test_for_implicit.class ${OUT}/TinyParser.class test-for-driver.scala
	${SCALAC} ${SCALACFLAGS} test-for-driver.scala

${OUT}/test_for_patterns_implicit.class : test-for-patterns${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestForPatternsDriver.class : ${OUT}/test_for_patterns_implicit.class ${OUT}/TinyParser.class test-for-patterns-driver.scala
	${SCALAC} ${SCALACFLAGS} test-for-patterns-driver.scala

${OUT}/test_case_patterns_implicit.class : test-case-patterns${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestCasePatternsDriver.class : ${OUT}/test_case_patterns_implicit.class ${OUT}/TinyParser.class test-case-patterns-driver.scala
	${SCALAC} ${SCALACFLAGS} test-case-patterns-driver.scala

${OUT}/test_nested_patterns_implicit.class : test-nested-patterns${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestNestedPatternsDriver.class : ${OUT}/test_nested_patterns_implicit.class ${OUT}/TinyParser.class test-nested-patterns-driver.scala
	${SCALAC} ${SCALACFLAGS} test-nested-patterns-driver.scala

${OUT}/test_circular_fields_implicit.class : test-circular-fields${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestCircularFieldsDriver.class : ${OUT}/test_circular_fields_implicit.class test-circular-fields-driver.scala
	${SCALAC} ${SCALACFLAGS} test-circular-fields-driver.scala

${OUT}/test_for_contributions_implicit.class : test-for-contributions${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestForContributionsDriver.class : ${OUT}/test_for_contributions_implicit.class test-for-contributions-driver.scala
	${SCALAC} ${SCALACFLAGS} test-for-contributions-driver.scala

${OUT}/test_collection_combiner_implicit.class : test-collection-combiner${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestCollectionCombinerDriver.class : ${OUT}/test_collection_combiner_implicit.class test-collection-combiner-driver.scala
	${SCALAC} ${SCALACFLAGS} test-collection-combiner-driver.scala

${OUT}/test_case_sequence_fallback_implicit.class : test-case-sequence-fallback${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestCaseSequenceFallbackDriver.class : ${OUT}/test_case_sequence_fallback_implicit.class test-case-sequence-fallback-driver.scala
	${SCALAC} ${SCALACFLAGS} test-case-sequence-fallback-driver.scala

${OUT}/test_function_field_implicit.class : test-function-field${IMPL_SUFFIX} ${OUT}/tiny_implicit.class
	${SCALAC} ${SCALACFLAGS} $<
	@touch $@

${OUT}/TestFunctionFieldDriver.class : ${OUT}/test_function_field_implicit.class test-function-field-driver.scala
	${SCALAC} ${SCALACFLAGS} test-function-field-driver.scala

.PHONY: SimpleBinding1Driver.run SimpleBinding2Driver.run SimpleBinding3Driver.run

SimpleBindingDriver.run : ${OUT}/SimpleBindingDriver.class
	${SCALA} ${JVMFLAGS} -cp ${OUT}:.:${APSLIB} SimpleBindingDriver ${ARGS}

SimpleBinding1Driver.run : ${OUT}/simple-binding1/SimpleBindingDriver.class
	${SCALA} ${JVMFLAGS} -cp ${OUT}/simple-binding1:${OUT}:.:${APSLIB} SimpleBindingDriver ${ARGS}

SimpleBinding2Driver.run : ${OUT}/simple-binding2/SimpleBindingDriver.class
	${SCALA} ${JVMFLAGS} -cp ${OUT}/simple-binding2:${OUT}:.:${APSLIB} SimpleBindingDriver ${ARGS}

SimpleBinding3Driver.run : ${OUT}/simple-binding3/SimpleBindingDriver.class
	${SCALA} ${JVMFLAGS} -cp ${OUT}/simple-binding3:${OUT}:.:${APSLIB} SimpleBindingDriver ${ARGS}

${OUT}/SimpleSncFiberDriver.class: ${OUT}/simple_snc_fiber_implicit.class ${OUT}/SimpleParser.class
	${SCALAC} ${SCALACFLAGS} simple-snc-fiber-driver.scala

.PHONY: %.run

%.run : ${OUT}/%.class
	scala ${JVMFLAGS} ${SCALAFLAGS} $* ${ARGS}

clean:
	rm -rf ${OUT_BASE}
	rm -f *.class ${SCALAGEN} ${MISCGEN}

PARSER_BASENAME = Simple

RUNS = classic-binding nested-cycles simple-binding simple-binding1 \
	simple-binding2 simple-binding3 simple-snc simple-snc-fiber

classic-binding: SCALA = classic-driver.scala
classic-binding: MAIN = Classic
classic-binding: EVALUATORS = DYNAMIC STATIC

nested-cycles: SCALA = nested-cycles-driver.scala
nested-cycles: MAIN = NestedCyclesDriver
nested-cycles: EVALUATORS = DYNAMIC STATIC

simple-snc: SCALA = simple-snc-driver.scala
simple-snc: MAIN = SimpleSncDriver
simple-snc: EVALUATORS = DYNAMIC FARROW

simple-snc-fiber: SCALA = simple-snc-fiber-driver.scala
simple-snc-fiber: MAIN = SimpleSncFiberDriver
simple-snc-fiber: EVALUATORS = DYNAMIC

simple-binding: SCALA = simple-binding-driver.scala
simple-binding: MAIN = SimpleBindingDriver
simple-binding: EVALUATORS = DYNAMIC STATIC

simple-binding1: SCALA = simple-binding-driver.scala
simple-binding1: MAIN = SimpleBindingDriver
simple-binding1: EVALUATORS = DYNAMIC STATIC

simple-binding2: SCALA = simple-binding-driver.scala
simple-binding2: MAIN = SimpleBindingDriver
simple-binding2: EVALUATORS = DYNAMIC STATIC

simple-binding3: SCALA = simple-binding-driver.scala
simple-binding3: MAIN = SimpleBindingDriver
simple-binding3: EVALUATORS = DYNAMIC STATIC

SHARED_SOURCES = tiny-parser.handcode.scala

RUNS = broad-fiber-cycle below-fiber-cycle below-single-fiber-cycle \
	local-fiber-cycle test-coll test-use-coll test-cycle use-global \
	test-fields test-for test-for-patterns test-case-patterns \
	test-nested-patterns test-finish

broad-fiber-cycle: SCALA = broad-fiber-cycle-driver.scala
broad-fiber-cycle: MAIN = BroadFiberCycleDriver
broad-fiber-cycle: EVALUATORS = DYNAMIC STATIC

below-fiber-cycle: SCALA = below-fiber-cycle-driver.scala
below-fiber-cycle: MAIN = BelowFiberCycleDriver
below-fiber-cycle: EVALUATORS = DYNAMIC STATIC

below-single-fiber-cycle: SCALA = below-single-fiber-cycle-driver.scala
below-single-fiber-cycle: MAIN = BelowSingleFiberCycleDriver
below-single-fiber-cycle: EVALUATORS = DYNAMIC STATIC

local-fiber-cycle: SCALA = local-fiber-cycle-driver.scala
local-fiber-cycle: MAIN = LocalFiberCycleDriver
local-fiber-cycle: EVALUATORS = DYNAMIC STATIC

test-coll: SCALA = test-coll-driver.scala
test-coll: MAIN = TestCollDriver
test-coll: EVALUATORS = DYNAMIC STATIC

test-use-coll: SCALA = test-use-coll-driver.scala
test-use-coll: MAIN = TestUseCollDriver
test-use-coll: EVALUATORS = DYNAMIC STATIC

test-cycle: SCALA = test-cycle-driver.scala
test-cycle: MAIN = TestCycleDriver
test-cycle: EVALUATORS = DYNAMIC STATIC

use-global: SCALA = use-global-driver.scala
use-global: MAIN = UseGlobal
use-global: EVALUATORS = DYNAMIC STATIC

test-fields: SCALA = test-fields-driver.scala
test-fields: MAIN = TestFieldsDriver
test-fields: EVALUATORS = DYNAMIC STATIC

test-for: SCALA = test-for-driver.scala
test-for: MAIN = TestForDriver
test-for: EVALUATORS = DYNAMIC STATIC

test-for-patterns: SCALA = test-for-patterns-driver.scala
test-for-patterns: MAIN = TestForPatternsDriver
test-for-patterns: EVALUATORS = DYNAMIC STATIC

test-case-patterns: SCALA = test-case-patterns-driver.scala
test-case-patterns: MAIN = TestCasePatternsDriver
test-case-patterns: EVALUATORS = DYNAMIC STATIC

test-nested-patterns: SCALA = test-nested-patterns-driver.scala
test-nested-patterns: MAIN = TestNestedPatternsDriver
test-nested-patterns: EVALUATORS = DYNAMIC STATIC

test-finish: SCALA = finish-driver.scala
test-finish: MAIN = FinishDriver
test-finish: EVALUATORS = DYNAMIC STATIC

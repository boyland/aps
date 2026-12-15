PARSER_BASENAME = NestedUbd

RUNS = nested-ubd nested-ubd-fiber

nested-ubd: SCALA = nested-ubd-driver.scala
nested-ubd: MAIN = NestedUbdDriver
nested-ubd: EVALUATORS = DYNAMIC STATIC FARROW

nested-ubd-fiber: SCALA = nested-ubd-fiber-driver.scala
nested-ubd-fiber: MAIN = NestedUbdFiberDriver
nested-ubd-fiber: EVALUATORS = DYNAMIC STATIC
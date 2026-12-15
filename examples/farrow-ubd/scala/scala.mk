PARSER_BASENAME = FarrowUbd

RUNS = farrow-ubd farrow-ubd-fiber

farrow-ubd: SCALA = farrow-ubd-driver.scala
farrow-ubd: MAIN = FarrowUbdDriver
farrow-ubd: EVALUATORS = DYNAMIC STATIC FARROW

farrow-ubd-fiber: SCALA = farrow-ubd-fiber-driver.scala
farrow-ubd-fiber: MAIN = FarrowUbdFiberDriver
farrow-ubd-fiber: EVALUATORS = DYNAMIC STATIC

PARSER_BASENAME = Bigger

RUNS = bigger-binding

bigger-binding: SCALA = bigger-binding-driver.scala
bigger-binding: MAIN = BiggerBindingDriver
bigger-binding: EVALUATORS = DYNAMIC STATIC

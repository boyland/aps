PARSER_BASENAME = Grammar

RUNS = first follow nullable

first: SCALA = first-driver.scala
first: MAIN = FirstDriver
first: EVALUATORS = DYNAMIC STATIC

follow: SCALA = follow-driver.scala
follow: MAIN = FollowDriver
follow: EVALUATORS = DYNAMIC STATIC

nullable: SCALA = nullable-driver.scala
nullable: MAIN = NullableDriver
nullable: EVALUATORS = DYNAMIC STATIC

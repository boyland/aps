object TestForContributionsDriver extends App {
  val tree = new M_TINY("Tiny")
  val root = tree.v_root(tree.v_branch(tree.v_leaf(3), tree.v_leaf(9)))
  val test = new M_TEST_FOR_CONTRIBUTIONS[tree.T_Result]("Loop contributions", tree)

  tree.finish()
  test.finish()

  val testRoot = root.asInstanceOf[test.T_Root]
  val results = Seq(
    test.v_empty_loop(testRoot),
    test.v_independent_loops(testRoot).sorted,
    test.v_field_result(testRoot))

  println("Results:")
  results.foreach(println)
}

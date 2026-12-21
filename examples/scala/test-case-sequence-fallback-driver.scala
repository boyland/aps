object TestCaseSequenceFallbackDriver extends App {
  val tree = new M_TINY("Tiny")
  val root = tree.v_root(tree.v_branch(tree.v_leaf(3), tree.v_leaf(9)))
  val test = new M_TEST_CASE_SEQUENCE_FALLBACK[tree.T_Result]("Sequence fallback", tree)

  tree.finish()
  test.finish()

  val testRoot = root.asInstanceOf[test.T_Root]
  val results = Seq(
    test.v_result(testRoot))

  println("Results:")
  results.foreach(println)
}

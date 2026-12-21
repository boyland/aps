object TestCollectionCombinerDriver extends App {
  val tree = new M_TINY("Tiny")
  val root = tree.v_root(tree.v_branch(tree.v_leaf(3), tree.v_leaf(9)))
  val test = new M_TEST_COLLECTION_COMBINER[tree.T_Result]("Collection combiners", tree)

  tree.finish()
  test.finish()

  val testRoot = root.asInstanceOf[test.T_Root]
  val results = Seq(
    test.v_integer_sum(testRoot),
    test.v_override_sum(testRoot))

  println("Results:")
  results.foreach(println)
}

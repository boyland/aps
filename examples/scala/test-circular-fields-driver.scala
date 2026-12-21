object TestCircularFieldsDriver extends App {
  val tree = new M_TINY("Tiny")
  val root = tree.v_root(tree.v_branch(tree.v_leaf(3), tree.v_leaf(9)))
  val test = new M_TEST_CIRCULAR_FIELDS[tree.T_Result]("Circular fields", tree)

  tree.finish()
  test.finish()

  val testRoot = root.asInstanceOf[test.T_Root]
  val results = Seq(
    test.v_collection_read_result(testRoot),
    test.v_field_read_result(testRoot),
    test.v_self_cycle_result(testRoot))

  println("Results:")
  results.foreach(println)
}

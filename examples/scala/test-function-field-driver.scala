object TestFunctionFieldDriver extends App {
  val tree = new M_TINY("Tiny")
  val root = tree.v_root(tree.v_branch(tree.v_leaf(3), tree.v_leaf(9)))
  val test = new M_TEST_FUNCTION_FIELD[tree.T_Result]("Function field", tree)

  tree.finish()
  test.finish()

  val testRoot = root.asInstanceOf[test.T_Root]
  val results = Seq(
    test.v_answer(testRoot))

  println("Results:")
  results.foreach(println)
}

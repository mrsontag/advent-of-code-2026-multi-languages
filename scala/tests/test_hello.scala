// The @main name must match the file name: run-tests.sh runs it by that name.
// Keep helpers inside the @main so copied tests don't clash on top-level names.
@main def test_hello(): Unit =
  def greeting: String = "Hello World!"

  if greeting != "Hello World!" then
    System.err.println(s"FAIL: unexpected greeting: $greeting")
    sys.exit(1)
  println("ok")

scalaVersion := "3.5.2"
name := "scala"

Compile / run / mainClass := Some("main")

// tests/ is the Test source folder: compiled separately from the solution, but
// tests can use the solution's code. run-tests.sh runs each with Test/runMain.
Test / unmanagedSourceDirectories := Seq(baseDirectory.value / "tests")

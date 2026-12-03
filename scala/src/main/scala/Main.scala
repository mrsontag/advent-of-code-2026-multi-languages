import java.nio.file.{Files, Paths}
import scala.jdk.CollectionConverters.*

@main def main(): Unit =
  val path = if Files.exists(Paths.get("input.txt")) then "input.txt" else "example.txt"
  val lines = Files.readAllLines(Paths.get(path)).asScala
  println(s"Scala: read ${lines.size} lines from $path")
  println("Part 1: TODO")
  println("Part 2: TODO")

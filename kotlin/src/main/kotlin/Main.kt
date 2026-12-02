import java.io.File

fun main() {
    val file = File("input.txt").takeIf { it.exists() } ?: File("example.txt")
    val lines = file.readLines()
    println("Kotlin: read ${lines.size} lines from ${file.name}")
    println("Part 1: TODO")
    println("Part 2: TODO")
}

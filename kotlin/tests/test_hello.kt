// The object name must match the file name: run-tests.sh runs it by that name.
object test_hello {
    fun greeting() = "Hello World!"

    @JvmStatic
    fun main(args: Array<String>) {
        if (greeting() != "Hello World!") {
            System.err.println("FAIL: unexpected greeting: ${greeting()}")
            kotlin.system.exitProcess(1)
        }
        println("ok")
    }
}

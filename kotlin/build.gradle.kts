plugins {
    kotlin("jvm") version "2.0.21"
    application
}

repositories {
    mavenCentral()
}

kotlin {
    jvmToolchain(21)
}

application {
    mainClass.set("MainKt")
}

// tests/ is compiled separately from the solution (a broken test never breaks
// `gradle run`), but tests can use the solution's code. run-tests.sh runs each
// test with: gradle runTest -PtestClass=<name>
val testsCompilation = kotlin.target.compilations.create("tests") {
    associateWith(kotlin.target.compilations.getByName("main"))
    defaultSourceSet.kotlin.srcDir("tests")
}

tasks.register<JavaExec>("runTest") {
    dependsOn(testsCompilation.compileTaskProvider)
    classpath = files(testsCompilation.output.allOutputs, testsCompilation.runtimeDependencyFiles)
    mainClass.set(providers.gradleProperty("testClass"))
}

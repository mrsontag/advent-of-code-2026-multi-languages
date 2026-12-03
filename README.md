# Advent of Code 2026 — Many Languages

My solutions to [Advent of Code 2026](https://adventofcode.com/2026), written in a variety of programming languages. Each day I pick **whichever language I want to use** from the list below, and each language runs in its own Docker container, so nothing needs to be installed locally.

## Languages

| Language | Docker image | VS Code extension |
| -------- | ------------ | ----------------- |
| Java   | `eclipse-temurin:21-jdk` | Extension Pack for Java |
| C#     | `mcr.microsoft.com/dotnet/sdk:9.0` | C# Dev Kit |
| C++    | `gcc:14` | C/C++ (Microsoft) |
| Go     | `golang:1.23` | Go (Google) |
| Rust   | `rust:1` | rust-analyzer |
| PHP    | `php:8.3-cli` | PHP Intelephense |
| Ruby   | `ruby:3.3` | Ruby LSP |
| Kotlin | `gradle:8-jdk21` | Kotlin (fwcd) |
| Swift  | `swift:6.0` | Swift (swiftlang) |
| Scala  | `sbtscala/scala-sbt` (pinned to Scala 3.5.2 / sbt 1.10.5) | Scala (Metals) |
| Dart   | `dart:stable` | Dart (Dart Code) |
| Lua    | `nickblah/lua:5.4` | Lua (LuaLS) |

## Layout

```
<language>/            one directory per language: java, csharp, cpp, go, rust, ...
  Dockerfile           container with that language's toolchain
  <source files>       starter program that reads input and prints both parts
  tests/test_*.<ext>   standalone test programs (see Testing below)
  run-tests.sh         runs every tests/test_*.<ext> inside the container
  example.txt          example input (committed)
  input.txt            your personal puzzle input (git-ignored)
docker-compose.yml     one service per language
test.sh                runs every language's tests in Docker
advent-of-code-2026.code-workspace   VS Code workspace + recommended extensions
```

## Running a solution

Put your puzzle input in `<language>/input.txt` (falls back to `example.txt` if absent), then:

```bash
docker compose run --rm go
```

Replace `go` with any language directory name. The language directory is mounted into the container, so edits on the host are picked up on the next run without rebuilding. Use `docker compose build go` if you change a Dockerfile.

## Testing

Tests for a language live in `<language>/tests/` and match the glob `tests/test_*.<ext>`, where `<ext>` is the language's file extension (`java`, `cs`, `cpp`, `go`, `rs`, `php`, `rb`, `kt`, `swift`, `scala`, `dart`, `lua`).

Each test is a small **standalone program**: it exits `0` if it passes and non-zero if it fails (printing a reason to stderr). Each language's `run-tests.sh` runs every file matching the glob with that language's toolchain, and `test.sh` does this in Docker:

```bash
./test.sh            # all languages
./test.sh rust lua   # just some
```

To add a test, drop a new `tests/test_<name>.<ext>` file in the language folder; it's picked up automatically. Each language ships with `tests/test_hello.<ext>` as an example, which checks the greeting is `Hello World!`.

Things to know:

- Tests are their own programs. To test code from the starter solution, put that code in a separate file and include/import it from the test using the language's normal mechanism (`#include` in C++, `require` in PHP/Ruby/Lua, `import` in Dart, `#[path]` modules in Rust, a sub-package in Go). This is **not** supported for Java, C# and Swift, because their runners compile only the single test file, so tests there must be self-contained. Kotlin and Scala tests are compiled separately from the solution (so a broken test never stops the solution from running) but can use its code directly.
- In Kotlin and Scala all test files are compiled together, so a compile error in one test (or two tests declaring the same top-level name) makes every test in that language fail.
- Kotlin and Scala run tests by name, so the Kotlin `object` and the Scala `@main` function must be named exactly like the file (e.g. `object test_foo` in `test_foo.kt`). In Scala, keep helper functions inside the `@main` so copied tests don't clash.
- Go tests must start with `//go:build ignore`, so that several `package main` test files can sit in one folder without conflicting.

## VS Code

Open `advent-of-code-2026.code-workspace` (File → Open Workspace from File…). VS Code will offer to install the recommended extensions for all twelve languages, plus the Docker extension.

## Notes

- Puzzle inputs are personal to each account and shouldn't be redistributed, so `input.txt` is git-ignored.
- Most Dockerfiles use floating tags (e.g. `golang:1.23`); the Scala image is pinned to an exact version because `sbtscala/scala-sbt` has no `latest` tag. Bump tags as needed.
- This setup is only tested on macOS with Docker Desktop. Containers run as root, so on a Linux host build output created in a language folder (`target/`, `build/`, `.gradle/`, ...) would be root-owned; that case is not handled.
- Gradle, sbt and Cargo dependencies are cached in named Docker volumes; `docker compose down -v` clears them.

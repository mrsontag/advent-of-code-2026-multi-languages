import Foundation

func greeting() -> String { "Hello World!" }

if greeting() != "Hello World!" {
    FileHandle.standardError.write(Data("FAIL: unexpected greeting: \(greeting())\n".utf8))
    exit(1)
}
print("ok")

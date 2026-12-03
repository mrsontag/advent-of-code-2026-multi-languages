import Foundation

let path = FileManager.default.fileExists(atPath: "input.txt") ? "input.txt" : "example.txt"
let text = try String(contentsOfFile: path, encoding: .utf8)
var trimmed = Substring(text)
while let last = trimmed.last, last.isNewline { trimmed.removeLast() }  // trailing newlines only
let lines = trimmed.isEmpty ? [] : trimmed.split(omittingEmptySubsequences: false, whereSeparator: \.isNewline)
print("Swift: read \(lines.count) lines from \(path)")
print("Part 1: TODO")
print("Part 2: TODO")

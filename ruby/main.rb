path = File.exist?("input.txt") ? "input.txt" : "example.txt"
lines = File.readlines(path, chomp: true)
puts "Ruby: read #{lines.size} lines from #{path}"
puts "Part 1: TODO"
puts "Part 2: TODO"

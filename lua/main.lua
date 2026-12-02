local f = io.open("input.txt")
local path = f and "input.txt" or "example.txt"
if f then f:close() end
local count = 0
for _ in io.lines(path) do count = count + 1 end
print(string.format("Lua: read %d lines from %s", count, path))
print("Part 1: TODO")
print("Part 2: TODO")

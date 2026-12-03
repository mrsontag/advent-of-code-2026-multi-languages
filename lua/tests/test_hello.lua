local function greeting() return "Hello World!" end

if greeting() ~= "Hello World!" then
  io.stderr:write("FAIL: unexpected greeting: " .. greeting() .. "\n")
  os.exit(1)
end
print("ok")

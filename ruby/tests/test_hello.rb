def greeting = "Hello World!"

if greeting != "Hello World!"
  warn "FAIL: unexpected greeting: #{greeting}"
  exit 1
end
puts "ok"

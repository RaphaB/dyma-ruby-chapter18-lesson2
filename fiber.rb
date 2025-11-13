fiber1 = Fiber.new do
  puts "[Fiber 1] Waiting for fiber2"
  Fiber.yield
  puts "[Fiber 1] Done"
end

fiber2 = Fiber.new do
  10.times do |i|
    puts "[Fiber 2] #{i}"
    sleep 0.2
  end
  fiber1.resume
end

fiber1.resume
fiber2.resume

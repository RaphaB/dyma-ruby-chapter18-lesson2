ractor1 = Ractor.new do
  puts "[Ractor 1] Waiting for message"
  msg = Ractor.receive
  puts "[Ractor 1] Received \"#{msg}\""
end

ractor2 = Ractor.new(ractor1) do |target|
  10.times do |i|
    puts "[Ractor 2] #{i}"
    sleep 0.2
  end
  target.send("Done")
end

ractor1.take
ractor2.take

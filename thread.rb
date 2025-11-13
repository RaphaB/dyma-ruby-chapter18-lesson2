threads = []

3.times do |i|
  threads << Thread.new do
    10.times do |j|
      puts "[Thread #{i}] #{j}"
      sleep 0.2
    end
  end
end

threads.each(&:join)

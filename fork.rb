puts "Avant fork : #{Process.pid}"

pid = Process.fork do
  puts "Enfant : #{Process.pid}"
  sleep 1
  puts "Fin du processus enfant"
end

puts "Parent : #{Process.pid}"
Process.wait(pid)
puts "Fin du processus parent"

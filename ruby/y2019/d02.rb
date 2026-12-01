require_relative "../intcode"

input = File.read("input/d02.txt").scan(/\d+/).map(&:to_i)
input[1], input[2] = 12, 2
intcode = Intcode.run(input)
p1 = intcode[0]
p2 = 0

1000.times do |noun|
  1000.times do |verb|
    input[1] = noun
    input[2] = verb
    intcode = Intcode.run(input)
    p2 = intcode[0]
    break if p2 == 19690720
  end
end

p [p1, p2]

input = File.readlines("input/d01.txt", chomp: true).map(&:to_i)
p1, p2 = 0, 0

input.each do |mass|
  fuel = mass / 3 - 2
  p1 += fuel

  while fuel > 0
    p2 += fuel
    fuel = fuel / 3 - 2
  end
end

p [p1, p2]

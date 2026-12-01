# rubocop:disable all

p File.readlines("input/d01.txt").map(&:to_i)
  .tally
  .then { |t| [t.min_by(3, &:last), t.max_by(3, &:last)] }
  .map { |e| e.map(&:first).reduce(:*) }
  .reverse

__END__
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76

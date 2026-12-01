class Intcode
  def self.run(input) = Intcode.new(input).tap(&:run)

  attr_reader :opcodes, :pointer

  def initialize(opcodes)
    @opcodes = opcodes
    @pointer = 0
  end

  def run
    process_opcode while pointer < opcodes.length
  end

  def opcode
    opcodes[pointer]
  end

  def [](index)
    opcodes[index]
  end

  def process_opcode
    case opcode
    when 1
      opcodes[opcodes[pointer + 3]] = opcodes[opcodes[pointer + 1]] + opcodes[opcodes[pointer + 2]]
      @pointer += 4
    when 2
      opcodes[opcodes[pointer + 3]] = opcodes[opcodes[pointer + 1]] * opcodes[opcodes[pointer + 2]]
      @pointer += 4
    when 99
      @pointer = opcodes.length
    else
      raise "Invalid opcode: #{opcode}"
    end
  end
end

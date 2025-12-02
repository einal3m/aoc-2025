class Day01
  class << self
    def part1(input)
      i = 50
      result = 0

      input.each do |line|
        amount = line[1..-1].to_i
        if line[0] == "R"
          i = (i + amount) % 100
        else
          i = (i + 100 - amount) % 100
        end

        result += 1 if i == 0
      end

      result
    end

    def part2(input)
      i = 50
      result = 0

      input.each do |line|
        amount = line[1..-1].to_i
        result += zero_count(i: i, amount: amount, direction: line[0])
        if line[0] == "R"
          i = (i + amount) % 100
        else
          i = (i + 100 - amount) % 100
        end

        result += 1 if i == 0
      end

      result
    end

    def zero_count(i:, amount:, direction:)
      return (i + amount - 1) / 100 if direction == "R"

      left_result = amount / 100
      left_result += 1 if i < (amount%100) && i != 0

      left_result
    end
  end
end

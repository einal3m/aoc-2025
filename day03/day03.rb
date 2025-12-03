class Day03
  class << self
    def part1(input)
      input.map do |line|
        batteries = line.chars.map(&:to_i)
        first_digit = batteries[0..-2].max

        first_digit_index = batteries.index(first_digit)
        second_digit = batteries[(first_digit_index + 1)..-1].max

        first_digit * 10 + second_digit
      end.sum
    end

    def part2(input, num_digits)
      input.map do |line|
        batteries = line.chars.map(&:to_i)

        digits = []
        min_i = 0
        num_digits.times do |i|
          digit = batteries[min_i..-(num_digits-i)].max
          digits << digit
          min_i = batteries[min_i..-1].index(digit) + 1 + min_i
        end

        digits.map.with_index do |digit, i|
          digit * (10 ** (num_digits - i - 1))
        end.sum
      end.sum
    end
  end
end

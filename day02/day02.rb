class Day02
  class << self
    def part1(input)
      input.split(",").map do |range|
        first, last = range.split("-").map(&:to_i)
        count_matches(first, last, /^(\d+)\1$/)
      end.sum
    end

    def count_matches(first, last, regex)
      count = 0

      (first..last).each do |num|
        if num.to_s =~ regex
          count+=num
        end
      end
      count
    end

    def part2(input)
      input.split(",").map do |range|
        first, last = range.split("-").map(&:to_i)
        count_matches(first, last, /^(\d+)\1+$/)
      end.sum
    end
  end
end

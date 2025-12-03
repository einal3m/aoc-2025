require_relative 'day03'

RSpec.describe Day03 do
  let(:input) { [ "987654321111111", "811111111111119", "234234234234278", "818181911112111"] }

  describe "Part One" do
    context 'examples' do

      it 'matches example result' do
        expect(Day03.part1(input)).to eq(357)
      end
    end

    context 'my input' do
      let(:input) { File.readlines( 'input.txt', chomp: true ).map { |x| x.to_s } }
      it 'equals what?' do
        puts ''
        puts '--------------------------'
        puts 'Answer to Day 01 Part One:'
        puts Day03.part1(input)
        puts '--------------------------'
      end
    end
  end

  describe "Part Two" do
    context 'examples' do
      it 'matches example result' do
        expect(Day03.part2(input, 2)).to eq(357)
        expect(Day03.part2(input, 12)).to eq(3121910778619)
      end
    end

    # 5519 too low
    context 'my input' do
      let(:input) { File.readlines( 'input.txt', chomp: true ).map { |x| x.to_s } }
      it 'equals what?' do
        puts ''
        puts '--------------------------'
        puts 'Answer to Day 01 Part Two:'
        puts Day03.part2(input, 12)
        puts '--------------------------'
      end
    end
  end
end

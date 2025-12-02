require_relative 'day01'

RSpec.describe Day01 do
  describe "Part One" do
    context 'examples' do
      let(:input) { ["L68", "L30", "R48", "L5", "R60", "L55", "L1", "L99", "R14", "L82"] }

      it 'matches example result' do
        expect(Day01.part1(input)).to eq(3)
      end
    end

    context 'my input' do
      let(:input) { File.readlines( 'input.txt', chomp: true ).map { |x| x.to_s } }
      it 'equals what?' do
        puts ''
        puts '--------------------------'
        puts 'Answer to Day 01 Part One:'
        puts Day01.part1(input)
        puts '--------------------------'
      end
    end
  end

  describe "zero_count" do
    it "works going right" do
      expect(Day01.zero_count(i: 20, amount: 40, direction: "R")).to eq(0)
      expect(Day01.zero_count(i: 20, amount: 140, direction: "R")).to eq(1)
      expect(Day01.zero_count(i: 20, amount: 240, direction: "R")).to eq(2)

      # ending up at zero:
      expect(Day01.zero_count(i: 20, amount: 80, direction: "R")).to eq(0)
      expect(Day01.zero_count(i: 20, amount: 280, direction: "R")).to eq(2)

      # one over zero:
      expect(Day01.zero_count(i: 20, amount: 81, direction: "R")).to eq(1)
      expect(Day01.zero_count(i: 20, amount: 281, direction: "R")).to eq(3)
    end

    it "works going left" do
      expect(Day01.zero_count(i: 20, amount: 10, direction: "L")).to eq(0)
      expect(Day01.zero_count(i: 20, amount: 110, direction: "L")).to eq(1)
      expect(Day01.zero_count(i: 20, amount: 210, direction: "L")).to eq(2)

      # ending up at zero:
      expect(Day01.zero_count(i: 20, amount: 20, direction: "L")).to eq(0)
      expect(Day01.zero_count(i: 20, amount: 220, direction: "L")).to eq(2)

      # one over zero:
      expect(Day01.zero_count(i: 20, amount: 21, direction: "L")).to eq(1)
      expect(Day01.zero_count(i: 20, amount: 221, direction: "L")).to eq(3)

      # starting at zero:
      expect(Day01.zero_count(i: 0, amount: 20, direction: "L")).to eq(0)
      expect(Day01.zero_count(i: 0, amount: 220, direction: "L")).to eq(2)
    end

  end

  describe "Part Two" do
    context 'examples' do
      let(:input) { ["L68", "L30", "R48", "L5", "R60", "L55", "L1", "L99", "R14", "L82"] }

      it 'matches example result' do
        expect(Day01.part2(input)).to eq(6)
      end
    end

    # 5519 too low
    context 'my input' do
      let(:input) { File.readlines( 'input.txt', chomp: true ).map { |x| x.to_s } }
      it 'equals what?' do
        puts ''
        puts '--------------------------'
        puts 'Answer to Day 01 Part Two:'
        puts Day01.part2(input)
        puts '--------------------------'
      end
    end
  end
end

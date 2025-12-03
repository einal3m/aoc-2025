require_relative 'day02'

RSpec.describe Day02 do
  let(:input) { "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124" }

  describe "Part One" do
    context 'examples' do

      # it 'finds ids with duplicate digits' do
      #   expect(Day02.count_ids_with_duplicate_digits(11, 22)).to eq(2)
      #   expect(Day02.count_ids_with_duplicate_digits(95, 115)).to eq(1)
      #   expect(Day02.count_ids_with_duplicate_digits(998, 1012)).to eq(1)
      #   expect(Day02.count_ids_with_duplicate_digits(1188511880, 1188511890)).to eq(1)
      #   expect(Day02.count_ids_with_duplicate_digits(222220, 222224)).to eq(1)
      #   expect(Day02.count_ids_with_duplicate_digits(1698522, 1698528)).to eq(0)
      #   expect(Day02.count_ids_with_duplicate_digits(446443, 446449)).to eq(1)
      #   expect(Day02.count_ids_with_duplicate_digits(38593856, 38593862)).to eq(1)
      #   expect(Day02.count_ids_with_duplicate_digits(565653, 565659)).to eq(0)
      #   expect(Day02.count_ids_with_duplicate_digits(824824821, 824824827)).to eq(0)
      #   expect(Day02.count_ids_with_duplicate_digits(2121212118, 2121212124)).to eq(0)
      # end

      it 'matches example result' do
        expect(Day02.part1(input)).to eq(1227775554)
      end
    end

    context 'my input' do
      let(:input) { File.readlines( 'input.txt', chomp: true ).first }
      it 'equals what?' do
        puts ''
        puts '--------------------------'
        puts 'Answer to Day 01 Part One:'
        puts Day02.part1(input)
        puts '--------------------------'
      end
    end
  end

  describe "Part Two" do
    context 'examples' do
      it 'matches example result' do
        expect(Day02.part2(input)).to eq(4174379265)
      end
    end

    context 'my input' do
      let(:input) { File.readlines( 'input.txt', chomp: true ).first }
      it 'equals what?' do
        puts ''
        puts '--------------------------'
        puts 'Answer to Day 01 Part Two:'
        puts Day02.part2(input)
        puts '--------------------------'
      end
    end
  end
end

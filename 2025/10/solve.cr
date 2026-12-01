require "colorize"

input = File.read("#{__DIR__}/input.txt").strip.lines

test0 = <<-TXT.lines
[.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
[...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
[.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}
TXT

def time_to_reach(input : String)
  diagram = input.match!(/\[(.*)\]/).[1].tr(".#", "01").reverse.to_i(base: 2)

  buttons = input.scan(/\(([^)]+)\)/).map do |x|
    x[1].split(",").map(&.to_i).reduce(0) { |m, i| m | (1 << i) }
  end

  puts diagram.to_s(2)
  puts buttons.map(&.to_s(2))

  reached = Set(Int32).new
  reached.add(0)
  queue = [0]

  (1..).each do |answer|
    new_queue = [] of Int32
    queue.each do |q|
      buttons.each do |button|
        next_q = button ^ q
        return answer if next_q == diagram
        next if reached.includes?(next_q)

        reached << next_q
        new_queue << next_q
      end
    end

    break if new_queue.empty?
    queue = new_queue
  end

  0
end

def part1(input : Array(String))
  input.sum { |x| time_to_reach(x).tap { |x| puts x } }
end

def part2(input : Array(String))
end

answer1 = 7
answer2 = ""

if part1(test0) == answer1
  puts "part 1: #{part1(input)}".colorize.yellow
else
  puts "part 1: expected: #{answer1}, actual: #{part1(test0)}"
end

if part2(test0) == answer2
  puts "part 2: #{part2(input)}".colorize.yellow
else
  puts "part 2: expected: #{answer2}, actual: #{part2(test0)}"
end

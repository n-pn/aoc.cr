
def shortest_match(s : String)
  (1..s.size).find! do |len|
    (0...len).all? do |r|
      first = nil
      (r...s.size).step(len).all? { |i| (c = s[i]) == '?' || (first ||= c) == c }
    end
  end
end

input = File.read("#{__DIR__}/input.txt").strip.lines
puts input.sum { |x| shortest_match(x) }
puts shortest_match(input.join)

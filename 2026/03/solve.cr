pts = Set({Int32, Int32}).new
File.read_lines("#{__DIR__}/input.txt").each_with_index do |line, r|
  line.each_char_with_index { |ch, c| pts << {r, c} if ch == '#' }
end

p1 = p2 = 0

pts.each do |r1, c1|
  pts.each do |r2, c2|
    dr, dc = r2 - r1, c2 - c1
    next unless dr >= 0 && dc > 0
    next unless pts.includes?({r1 + dc, c1 - dr}) && pts.includes?({r2 + dc, c2 - dr})
    p1 += 1 if dr == 0
    p2 += 1
  end
end

puts p1, p2

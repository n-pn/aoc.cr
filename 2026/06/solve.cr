def distance(map, idx)
  seen, curr = {idx => 0}, [idx]
  curr.each { |x| map[x].each { |y| seen.put_if_absent(y) { curr << y; seen[x] + 1 } } }
  seen
end

map = Hash(Int32, Set(Int32)).new { |h, k| h[k] = Set(Int32).new }

File.each_line("#{__DIR__}/input.txt") do |line|
  x, *a = line.split(/\D/).map(&.to_i)
  a.each { |b| map[x] << b; map[b] << x }
end

corners = map.keys.select { |k| map[k].size == 2 }

dist0 = distance(map, corners[0])              # first corner, pick any
corner1 = corners[1..].min_by { |c| dist0[c] } # find an adjacent corner
dist1 = distance(map, corner1)                 # distances from second corner

diff = dist0[corner1]
puts map.keys.find! { |id| dist0[id] == diff && dist1[id] == diff }

# Part 2: (dist0, dist1) is an affine transform of (r, c), so the target
# coordinates are an affine transform of (dist0, dist1). Express light `pos`
# relative to light 1 as (a/det)*u + (b/det)*v via Cramer's rule, then apply
# the same weights to the target coordinates p1, p2, p3.
pos = 2026
p1, p2, p3 = {47, 30}, {29, 59}, {56, 35}

ux, uy = dist0[2] - dist0[1], dist1[2] - dist1[1]     # basis vector 1 -> 2
vx, vy = dist0[3] - dist0[1], dist1[3] - dist1[1]     # basis vector 1 -> 3
wx, wy = dist0[pos] - dist0[1], dist1[pos] - dist1[1] # target vector 1 -> pos

det = ux * vy - uy * vx
a = wx * vy - wy * vx
b = ux * wy - uy * wx

puts (0..1).join(',') { |i| p1[i] + (a * (p2[i] - p1[i]) + b * (p3[i] - p1[i])) // det }

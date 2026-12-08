ids = Hash(String, Int32).new { |h, k| h[k] = h.size }
eqs = [] of {Array({Int32, Float64}), Float64, Float64}

File.each_line("#{__DIR__}/input.txt") do |line|
  case line
  when /(\w+) is at (\d+),(\d+)/
    eqs << {[{ids[$1], 1.0}], $2.to_f64, $3.to_f64}
  when /(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/
    eqs << {[{ids[$1], 1.0}, {ids[$4], -1.0}], $2.to_f64, $3.to_f64}
  when /(\w+) is between (\w+) and (\w+)/
    eqs << {[{ids[$1], 2.0}, {ids[$2], -1.0}, {ids[$3], -1.0}], 0.0, 0.0}
  end
end

n = ids.size
m = eqs.size
mat = Array.new(m) { Array.new(n + 2, 0.0) }

eqs.each_with_index do |(terms, bx, by), r|
  row = mat[r]
  terms.each { |(c, coeff)| row[c] += coeff }
  row[n] = bx
  row[n + 1] = by
end

pivot_row = 0
pivot_for_col = Array.new(n, -1)

n.times do |col|
  break if pivot_row >= m

  best_r = pivot_row
  best_v = mat[pivot_row][col].abs
  ((pivot_row + 1)...m).each do |r|
    v = mat[r][col].abs
    if v > best_v
      best_v = v
      best_r = r
    end
  end

  next if best_v < 1e-9

  mat.swap(pivot_row, best_r)
  prow = mat[pivot_row]
  inv = 1.0 / prow[col]
  (col...(n + 2)).each { |c| prow[c] *= inv }

  m.times do |r|
    next if r == pivot_row
    row = mat[r]
    factor = row[col]
    next if factor.abs < 1e-12
    (col...(n + 2)).each { |c| row[c] -= factor * prow[c] }
  end

  pivot_for_col[col] = pivot_row
  pivot_row += 1
end

coord = ->(name : String) do
  r = pivot_for_col[ids[name]]
  raise "#{name} is undetermined" if r == -1
  "#{mat[r][n].round.to_i64},#{mat[r][n + 1].round.to_i64}"
end

puts coord.call("SHOVEL"), coord.call("X")

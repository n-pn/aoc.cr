def eval(v, s)
  case s
  when "bksp"       then v // 10
  when "oct"        then v.to_s(8).to_i
  when /^\*(.*)/    then v * $1.to_i
  when /^\/(.*)/    then v // $1.to_i
  when /(.*)->(.*)/ then v.to_s.tr($1, $2).to_i
  else                   v * 10 + s.to_i
  end
end

def solve(btns, steps = Int32::MAX)
  seen, curr = Set{0}, [0]

  steps.times do
    break if curr.empty?
    curr = curr.flat_map { |v| btns.map { |s| eval(v, s) }}.select { |v| v < 10_000 && seen.add?(v) }
  end

  seen.sum
end

btns = File.read("#{__DIR__}/input.txt").scan(/\[(.+?)\]/).map &.[1]
puts solve(btns, steps: 3), solve(btns)

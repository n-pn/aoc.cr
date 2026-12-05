def parse(input)
  input.scan(/\[(.+?)\]/).map do |m|
    case s = m[1]
    when "bksp"             then ->(v : Int32) { v // 10 }
    when "oct"              then ->(v : Int32) { v.to_s(8).to_i }
    when .starts_with?('*') then n = s[1..].to_i; ->(v : Int32) { v * n }
    when .starts_with?('/') then n = s[1..].to_i; ->(v : Int32) { v // n }
    when .includes?("->")   then a, b = s.split("->"); ->(v : Int32) { v.to_s.tr(a, b).to_i }
    else                         n = s.to_i; ->(v : Int32) { v * 10 + n }
    end
  end
end

def solve(btns, steps = Int32::MAX, limit = Int32::MAX)
  seen = Set{0}
  curr = [0]

  steps.times do
    break if curr.empty?
    curr = curr.flat_map { |v| btns.map &.call(v) }.select { |v| v < limit && seen.add?(v) }
  end

  seen.sum
end

btns = parse(File.read("#{__DIR__}/input.txt").strip)
puts solve(btns, steps: 3), solve(btns, limit: 10_000)

raw = File.read("#{__DIR__}/input.txt").strip.chars.map { |c| "roygbv".index!(c) }
{raw, raw.sort_by(&.-.% 6)}.each { |a| puts ([0] + a).each_cons_pair.sum { |l, r| (r - l - 1) % 6 + 1 } }

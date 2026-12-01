require "colorize"

input = File.read("#{__DIR__}/input.txt").strip.lines.map(&.to_i)
array = input.tally.to_a.sort_by(&.[1]).map(&.[0])
puts array.last(3).product, array.first(3).product

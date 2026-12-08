def solve(seed, s, n)
  index = (s - 1...s + n - 1).to_a
  s_len = seed.size.to_i64
  steps = 0_i64

  while s_len <= index.last
    steps += 1
    s_len += steps
  end

  steps.downto(1) do |step|
    s_len -= step
    index.map! { |k| k >= s_len ? (step * 2 - k + s_len - 2) : k }
  end

  index.join { |i| seed[i] }
end

input = File.read("#{__DIR__}/input.txt").lines

seed = input[0].lchop("Seed: ")
start = input[1].lchop("Password start: ").to_i64
len = input[2].lchop("Password length: ").to_i

puts solve(seed, start, len)
puts solve(seed, start + 100_000_000_000_000_i64, len)

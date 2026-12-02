# Day 2 - Advent of Code
# Puzzle 2

COLORS = "roygbv"

program = File.read("input.txt").strip
remaining = program.each_char.tally
position = 0
total = 0

until remaining.empty?
    color, distance = remaining.keys.map { |c|
        d = (COLORS.index(c) - position) % COLORS.length
        [c, d.zero? ? COLORS.length : d]
    }.max_by { |_color, d| d }

    total += distance
    position = COLORS.index(color)
    remaining[color] -= 1
    remaining.delete(color) if remaining[color].zero?
end

puts total

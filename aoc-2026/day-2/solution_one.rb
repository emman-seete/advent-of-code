# Day 2 - Advent of Code
# Puzzle 1

COLORS = "roygbv"

program = File.read("input.txt").strip
position = 0
total = 0

program.each_char do |color|
    target = COLORS.index(color)
    distance = (target - position) % COLORS.length
    distance = COLORS.length if distance.zero?
    total += distance
    position = target
end

puts total

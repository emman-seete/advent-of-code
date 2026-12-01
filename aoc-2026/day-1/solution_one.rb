# Day 1 - Advent of Code
# Puzzle 1

container_ids = File.readlines("input.txt", chomp: true)
    .reject(&:empty?)
    .map(&:to_i)

counts = container_ids.tally
common_ids = counts.max_by(3) { |_id, count| count }

puts "#{common_ids.map(&:first).reduce(:*)}"

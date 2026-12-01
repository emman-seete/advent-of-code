# Day 1 - Advent of Code
# Puzzle 2

container_ids = File.readlines("input.txt", chomp: true)
    .reject(&:empty?)
    .map(&:to_i)

counts = container_ids.tally
least_common_ids = counts.min_by(3) { |_id, count| count }

puts "#{least_common_ids.map(&:first).reduce(:*)}"

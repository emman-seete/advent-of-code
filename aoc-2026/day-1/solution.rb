# Day 1 - Advent of Code

container_ids = File.readlines("input.txt", chomp: true)
    .reject(&:empty?)
    .map(&:to_i)

puts "#{container_ids}"

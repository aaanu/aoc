def part1
  answer = 0
  filename = ARGV[0] # The first command-line argument is the filename
  if filename
    File.foreach(filename) do |line|
      left_pointer = 0
      max_joltage = nil
      while left_pointer < line.length - 2
        rest_of_line = line[(left_pointer + 1)..-1]
        max_number_in_rest_of_line = (rest_of_line.chars.map(&:to_i)).max
        joltage = line[left_pointer].to_i * 10 + max_number_in_rest_of_line
        if max_joltage.nil? || joltage > max_joltage
          max_joltage = joltage
        end
        left_pointer += 1
      end
      answer += max_joltage
    end
  else
    puts "Please provide an input filename as an argument."
  end
  puts "Part 1 Answer: #{answer}"
end

part1()
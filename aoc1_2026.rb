input_path = ARGV[0] || File.join(__dir__, 'development', 'input.txt')

unless File.exist?(input_path)
  warn "Input file not found: #{input_path}"
  warn 'Pass a file path as the first argument to override.'
  exit 1
end

visited = Hash.new(0)

File.foreach(input_path, chomp: true).with_index do |line, index|
  next if line.empty?
  visited[line.to_i] += 1
end

top_3_numbers = visited.max_by(3) { |num, count| count }.map(&:first)
bottom_3_numbers = visited.min_by(3) { |num, count| count }.map(&:first)
puts top_3_numbers.reduce(:*)
puts bottom_3_numbers.reduce(:*)
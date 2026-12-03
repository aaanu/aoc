file_path = '/Users/anuradhagulati/Downloads/input_aoc2.txt'
file_content = File.read(file_path)
round = "roygbvroygbv"
round_length = 6
letter_index = "r" # we start at r 
total_distance = 0
file_content = ARGV[0] || file_content
for char in file_content.chars
  if round.include?(char) # filter out spaces and new lines
    where_we_are_right_now = round.index(letter_index)
    where_we_need_to_go = round.index(char, where_we_are_right_now + 1)
    total_distance += where_we_need_to_go - where_we_are_right_now
    letter_index = char
  else
    puts "Character #{char} not found in round"
  end
end
puts total_distance

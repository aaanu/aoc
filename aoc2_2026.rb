file_path = '/Users/anuradhagulati/Downloads/input.txt'
file_content = File.read(file_path)
round = "roygbvroygbv"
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

# part 2
# takes current position and a candidate next letter, returns the distance
def distance_between(where_im_at, candidate_next_letter)
  # given r and r, return 6
  # given r and o return 1
  # given r and v return 5
  round = "roygbvroygbv"
  where_im_at_index = round.index(where_im_at)
  return round.index(candidate_next_letter, where_im_at_index + 1) - where_im_at_index
end

# takes current letter and all remaining available letters , returns best immediate next letter
def next_best_letter(where_im_at, remaining_letters)
  all_possible_distances = Hash.new
  for char in "roygbv".chars
    distance = distance_between(where_im_at, char)
    all_possible_distances[char] = distance
  end
  sorted = all_possible_distances.sort_by { |_, value| -value }.to_h # sort highest to lowest
  sorted.each_key do |key|
    if remaining_letters.include?(key)
      return key
    end
  end
end

program = file_content.chars
program.delete("\n")
new_program = ""
starting_letter = "r"
until program.empty?
  next_best = next_best_letter("r", program)
  if next_best.is_a?(String)
    puts "next_best: #{next_best}"
    puts "program: #{program}"
    new_program << next_best
    program.delete_at(program.index(next_best)) if program.include?(next_best)
    # for string testing program.sub!(next_best, "")
    starting_letter = next_best
  end
end
round = "roygbvroygbv"
letter_index = "r"
total_distance = 0
for char in new_program.chars
  if round.include?(char) # filter out spaces and new lines
    where_we_are_right_now = round.index(letter_index)
    where_we_need_to_go = round.index(char, where_we_are_right_now + 1)
    total_distance += where_we_need_to_go - where_we_are_right_now
    letter_index = char
  else
    puts "Character #{char} not found in round"
  end
end
puts "new program total distance: #{total_distance}"
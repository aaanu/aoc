# dial starts at 50
# part 1: return number of times dial points at 0
# part 2: return number of times dial passes 0 + times it lands on 0
# left means numbers decrease, right means numbers increase

filename = ARGV[0] # The first command-line argument is the filename
password = 0
index = 0
starting_position = 50

def rotate(start, direction, steps)
  if direction == 'L'
    (start - steps) % 100
  elsif direction == 'R'
    (start + steps) % 100
  else
    raise "Invalid direction: #{direction}"
  end
end

def passes(start, direction, steps)
    count = 0

    if direction == 'L'
      left_difference = start # how far is it from 0 if going left
      if start > 0 && steps > left_difference
        remaining = steps - left_difference # steps left after reaching 0
        count = 1 + (remaining / 100) # 1 for first pass + how many additional times we pass 0
        final_position = (start - steps) % 100
        if final_position == 0
          # subtract if we land on 0 since that is counted separately
          count -= 1
        end
      elsif start == 0 && steps > 0
        count = steps / 100
        if steps % 100 == 0
          # subract if we land on 0 since that is counted separately
          count -= 1
        end
      end
    elsif direction == 'R'
      right_difference = 100 - start
      if right_difference > 0 && steps > right_difference
        remaining = steps - right_difference
        count = 1 + (remaining / 100)
        final_position = (start + steps) % 100
        if final_position == 0
          count -= 1
        end
      end
    end

    return count
  end

def lands(start, direction, steps)
  position = rotate(start, direction, steps)
  if position == 0
    return 1
  else
    return 0
  end
end

if filename
  File.foreach(filename) do |line|
    if index == 0
      starting_position = 50
      index += 1
    end
    direction = line[0]
    steps = line[1..-1].to_i
    times_it_passes_zero = passes(starting_position, direction, steps)
    times_lands_on_zero = lands(starting_position, direction, steps)
    position = rotate(starting_position, direction, steps)
    password += times_it_passes_zero + times_lands_on_zero
    starting_position = position
  end
else
  puts "Please provide an input filename as an argument."
end
puts "Password is: #{password}"

require 'stringio'
default_path = File.expand_path('../input-3.txt', __dir__)
arg = ARGV[0]

# input_txt = File.open(default_path, 'r')
input = File.readlines(default_path, chomp: true).join

total_number_of_instructions = 0

def valid_instruction(barcode, instruction_length)
    encountered = Hash.new
    barcode.each_char.with_index do |char, i|
        instruction_position = i % instruction_length
        instruction_color = char
        if instruction_color == "?"
            next
        else
            if encountered[instruction_position]
                if encountered[instruction_position] == instruction_color
                    next
                else
                    return false
                end
            else
                encountered[instruction_position] = instruction_color
            end
        end
    end
    return true
end

for i in 1..input.length
    is_valid = valid_instruction(input, i)
    if is_valid
        total_number_of_instructions += i
        break # break out of this for loop and move on to the next line
    end
end

puts "total number of instructions: #{total_number_of_instructions}"
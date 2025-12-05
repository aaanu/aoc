input = "990244-1009337,5518069-5608946,34273134-34397466,3636295061-3636388848,8613701-8663602,573252-688417,472288-533253,960590-988421,7373678538-7373794411,178-266,63577667-63679502,70-132,487-1146,666631751-666711926,5896-10827,30288-52204,21847924-21889141,69684057-69706531,97142181-97271487,538561-555085,286637-467444,93452333-93519874,69247-119122,8955190262-8955353747,883317-948391,8282803943-8282844514,214125-236989,2518-4693,586540593-586645823,137643-211684,33-47,16210-28409,748488-837584,1381-2281,1-19"

def part1(input)
  answer = 0
invalid_ids = []
ranges = input.split(",")
for range in ranges
  bounds = range.split("-").map(&:to_i)
  lower = bounds[0]
  upper = bounds[1]
  (lower..upper).each do |num|
    if num.to_s.length % 2 == 0
      half_length = num.to_s.length / 2
      first_half = num.to_s[0...half_length]
      second_half = num.to_s[half_length..-1]
      if first_half == second_half
        invalid_ids << num
      end
    end
  end
end
answer = invalid_ids.sum
puts "Answer is: #{answer}"
end

def repeated_substring?(s)
  return false if s.empty?
  ((s + s)[1...-1]).include?(s)
end

def part2(input)
  answer = 0
invalid_ids = []
ranges = input.split(",")
for range in ranges
  bounds = range.split("-").map(&:to_i)
  lower = bounds[0]
  upper = bounds[1]
  (lower..upper).each do |num|
    if repeated_substring?(num.to_s)
      invalid_ids << num
    end
  end
end
answer = invalid_ids.sum
puts "Answer is: #{answer}"
end

part1(input)
part2(input)
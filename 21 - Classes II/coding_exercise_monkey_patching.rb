# Monkey-patch the Array class to add a more_than_once? predicate method
# The method should accept an argument representing an element
# The method should return true if the element occurs more than once
# within the array.
puts "More than once?"
class Array
  def more_than_once?(num)
    return false unless self.include?(num)

    count = 0
    self.each { |element| count += 1 if element == num }

    return true ? count > 1 : false
  end
end

my_array = [1, 2, 2, 3]
p my_array.more_than_once?(2) # => true
p my_array.more_than_once?(3) # => false
puts "\n"


# Monkey-patch the Hash class to add a common_keys_and_values method
# The method should return an array consisting of the elements
# that can be found among BOTH the hash's keys and values.
puts "Common Keys and Values:"
class Hash
  def common_keys_and_values
    keys = self.keys
    values = self.values

    array = []
    keys.each do |key|
      values.each { |value| array << key unless key != value }
    end

    array
  end
end

my_hash = { a: "hello", b: "goodbye", "goodbye" => 5 }
p my_hash.common_keys_and_values  # => ["goodbye"]

# other_hash = {a: "b", c: "b", "b" => 1}
# p other_hash.common_keys_and_values # => ["b", "b"]

puts "\n"
puts "Solution by Boris:"

class Array
  def more_than_once?(num)
    self.count(num) > 1
  end
end

my_array = [1, 2, 2, 3]
p my_array.more_than_once?(2) # => true
p my_array.more_than_once?(3) # => false
puts "\n"

class Array
  def common_keys_and_values
    self.keys & self.values  
  end  
end

my_hash = { a: "hello", b: "goodbye", "goodbye" => 5 }
p my_hash.common_keys_and_values  # => ["goodbye"]
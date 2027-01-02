=begin

Class Variable:
- a piece of data that lives on class rather than on instance
- it is written using two `@@` symbols + the variable name
- we can also access the value of our class variables through instance methods but it kind of defeats the purpose
- if there is a self, its a class method, otherwise it is an instance

=end

class Bicycle
  # Write the class variable
  @@count = 0

  # Let's write a class method for the class variable
  def self.count
    @@count
  end

  # Write the initialize method
  def initialize
    # We increment the class variable by 1
    @@count += 1
  end

  # It's also possible to write an instance method to access the value of the class variable
  def count
    @@count
  end
end

p Bicycle.count # => 0

# Instantiate 3 objects
Bicycle.new
Bicycle.new
Bicycle.new

p Bicycle.count # => 3

# b1 instance represents our object
b1 = Bicycle.new
p b1.count # => 4
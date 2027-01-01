=begin

Anti-pattern: 
  - a "pattern" to avoid when writing code.
  - This help us anticipate bugs or produce better code that is not prone to bugs.
  - Its important 

Derived value:
  - a value that is calculated/computed from another piece of state
=end

class Rectangle
  attr_accessor :height, :width

  def initialize(height, width)
    @height = height
    @width = width

    # If we place it in the initialize method, it constantly retain its default values unless we extract it into a separate method
    @area = height * width 
  end

  # Extract the area as an instance method in case the default values of height and width constantly change
  def area
    height * width
  end
end

r = Rectangle.new(3, 5)
p r.area # => 15 

r.height = 10
p r.area # => 50

r.height = 8
p r.area # => 40
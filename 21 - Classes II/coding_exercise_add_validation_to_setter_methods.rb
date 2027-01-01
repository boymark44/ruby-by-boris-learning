# Define a Product class below.
#
# A Product object should initialize with a @name and @price
# These values should by set to arguments to the initialize method
# @name will be a string and @price will be a floating-point value.
#
# Define getter methods for the 2 instance variables.
#
# Define setter methods for the 2 instance variables.
#
# When overwriting the product's price, the new price should be
# greater than 0. If it's not greater than 0, do not overwrite 
# the old price value.
#
# When overwriting the product's name, the new name should have a
# length between 3 and 20 characters. If it doesn't fulfill that
# criteria, overwrite the name to "TBD" instead.
#
# SAMPLE CODE:
#
# book = Product.new("1984", 9.99)
# p book.name # "1984"
#
# book.name = "Harry Potter"
# p book.name # "Harry Potter"
#
# book.name = "OK"
# p book.name # "TBD"
#
# p book.price # 9.99
#
# book.price = 24.99
# p book.price # 24.99
#
# book.price = -100
# p book.price # 24.99

class Product
  attr_accessor :name, :price

  def initialize(name, price)
    @name = name
    @price = price
  end

  def name=(new_name)
    @name = valid_name?(new_name) ? new_name : "TBD"
  end

  def price=(new_price)
    if new_price >= 0
      @price = new_price
    end
  end

  private

  def valid_name?(new_name)
    new_name.length >= 3 && new_name.length <= 20
  end
end

book = Product.new("1984", 9.99)
puts "Default name: #{book.name}"
puts "Default price: #{book.price}"
puts "\n"

# Test: Overwrite the name to "Harry Potter"
# Test: Overwrite the name to "Ok", it should return "TBD"
book.name = "Harry Potter"
puts "Updated name: #{book.name}"
book.name = "Ok" # => Since the length is not within the specific range, therefore it should return "TBD"
puts "Updated name: #{book.name}"
puts "\n"

# Test: Update the price to 24.99 and -100
book.price = 24.99
puts "Updated price: #{book.price}"
book.price = -100
puts "Updated price: #{book.price}"
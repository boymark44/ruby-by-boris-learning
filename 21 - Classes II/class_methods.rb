=begin

Class Methods:
- are methods invoked on class rather than on instance
- it can be called on a class even if instances do not exist
- this is to make creation of objects much more customizable
- there are two ways how we can make custom class methods where it all boils down to adaptability which is the advantage of version 2

=end

# Version 1: prone to bugs
# class Vehicle
#   def Vehicle.car
#     puts "I'm a class method"
#   end
# end

# Vehicle.car


# Version 2:
class Vehicle
  attr_reader :wheels, :passengers

  def initialize(wheels, passengers)
    @wheels = wheels
    @passengers = passengers
  end

  def self.car
    Vehicle.new(4, 6)
  end

  def self.truck
    Vehicle.new(16, 2)
  end
end

car = Vehicle.car
p car.wheels
p car.passengers
puts "\n"

truck = Vehicle.truck
p truck.wheels
p truck.passengers
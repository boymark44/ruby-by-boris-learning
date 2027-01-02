=begin

self:
- is the reference to the class itself
- the advantage of this approach is less syntax over the first two versions we encountered earlier

=end


class Vehicle   

  # The community prefers to put it to the top.
  # No correct way of doing because ruby knows but this is a community convention.
  class << self
    def car
      new(4, 6)
    end

    def truck
      new(16, 2)
    end
  end

  # The getter methods
  attr_reader :wheels, :passengers

  def initialize(wheels, passengers)
    @wheels = wheels
    @passengers = passengers
  end

  # The version 2
  # def self.car
  #   Vehicle.new(4, 6)
  # end
  
  # def self.truck
  #   Vehicle.new(16, 2)
  # end
end

car = Vehicle.car
p car.wheels
p car.passengers

truck = Vehicle.truck
p truck.wheels
p truck.passengers
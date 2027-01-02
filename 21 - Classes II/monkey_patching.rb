=begin

Monkey Patching
- Adding functionality to an existing ruby class
- When doing monkey patching, be careful that your custom method do not overwrite the same method already exist, 
  otherwise you might have swap that existing method with yours and render the original method as useless.
- However monkey patching is not advisable. But the alternative is use your own custom classes.

=end

class String
  def count_vowels
    self.downcase.count("aeiou")
  end
end

p "hello".count_vowels # => 2
p "refrigerator".count_vowels # => 5


class Array
  def sorted?
    self == self.sort
  end
end

p [1, 2, 3].sorted? # => true
p [4, 2, 7].sorted? # => false
=begin

Class Definition Over Time:
- The purpose why we can update the content of our class or Blueprint is because ruby classes are remarkably built for flexibility and extension.
- We can just actually move the instance method read() for better readability, we just want to demonstrate that we can expand the class and write it this way.
- Ruby makes it easy to expand and modify existing classes.

=end

class Book
  attr_reader :title, :author, :pages

  def initialize(title, author, pages)
    @title = title
    @author = author
    @pages = pages
  end
end

goosebumps = Book.new("Night of the Living Dummy", "R.L. Stine", 100)

class Book
  def read
    1.step(pages, 10) { |page| puts "Reading page #{page}" }
    puts "Done! #{title} was a great book!"
  end
end

goosebumps.read
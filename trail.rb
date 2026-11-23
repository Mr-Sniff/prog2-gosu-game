class Trail
  def initialize(size)
    @x = 0
    @y = 0
    @size = size
    @particles = []
  end

  def update
    @particles << Particle.new(@x, @y, @size)
    @particles.reject!(&:dead?)
  end

  def set_pos(x, y)
    @x = x
    @y = y
  end

  def draw
    @particles.each(&:draw)
  end
end

class Particle
  def initialize(x, y, size)
    @lifetime = 2000
    @start_time = Gosu.milliseconds
    @size = size
    @x = x
    @y = y
  end

  def dead?
    Gosu.milliseconds > @lifetime + @start_time
  end

  def col
    Gosu::Color.from_ahsv(10, 5, 0.99, 1.0)
  end

  def draw
    Gosu.draw_rect(@x - @size/2, @y - @size/2, @size, @size, col)
  end
end

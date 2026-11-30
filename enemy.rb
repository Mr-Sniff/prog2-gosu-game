require_relative 'stacker.rb'
require_relative 'trail.rb'

class Enemy < Stacker
  def initialize
    super 
    @x, @y = random_edge_position

    @spd = 5
    @spawn_time = Gosu.milliseconds
    @lifetime = 10000
    @move_direction = rand(0..360)
    @move_direction = Gosu.angle(@x, @y, rand(0..View::WIDTH), rand(0..View::HEIGHT))
    @collision_radius = 50
  end

  def dead?
    Gosu.milliseconds > @spawn_time + @lifetime
  end

  def move
    @x += Gosu::offset_x(@move_direction, @spd)
    @y += Gosu::offset_y(@move_direction, @spd)
  end

  def random_edge_position
    margin = 100
    case rand(4)
    when 0 then [rand(-margin..View::WIDTH + 100), -margin]                # top
    when 1 then [rand(-margin..View::WIDTH + 100), View::HEIGHT + margin]  # bottom
    when 2 then [-margin, rand(-margin..View::HEIGHT + 100)]               # left
    else        [View::WIDTH + margin, rand(-margin..View::HEIGHT + margin)]  # right
    end
  end

  def angle 
    @move_direction
  end
end


class LavaPillar < Enemy
  def initialize
    super
    @trail = Trail.new(60)
    @collision_radius = 35
  end

  def update
    super
    @trail.set_pos(@x, @y)
    @trail.update
  end

  def draw
    @trail.draw
    super
  end

  def shape(mult, col)
    size = 60+(mult*10)
    Gosu.draw_rect(@x - size/2, @y - size/2, size, size, col)
  end

  def color(i)
    hue = (10 + 2*i) % 360
    Gosu::Color.from_hsv(hue, 5, 0.9)
  end
end

class LaserGate < Enemy
  def initialize
    super
    @collision_radius = 20
  end

  def update
    super
  end

  def shape (mult, col)
    size = 30+(mult*10)
    Gosu.draw_rect(@x-150 - size/2, @y - size/2, size, size, col)
    Gosu.draw_rect(@x+150  - size/2, @y - size/2, size, size, col)

    if (mult*15).round%5 == 4
      Gosu.draw_rect(@x-150  - 6/2, @y - 2/2, 300, 2, Gosu::Color.rgb(255, 0, 0))
    end
  end

  def color(i)
    brightness = i*10+30
    Gosu::Color.rgb(brightness, brightness ,brightness)
  end
  

end

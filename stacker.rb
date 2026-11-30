class Stacker
  CIRCLE_SEGMENTS = 48

  attr_reader :x, :y
  attr_accessor :collision_radius

  def initialize
    @x = View::WIDTH/2
    @y = View::HEIGHT/2
    @time_offset = rand(0..5000)
    @collision_radius = 50
  end

  def distance_to(other)
    Math.hypot(@x - other.x, @y - other.y)
  end

  def collides_with?(other)
    distance_to(other) < @collision_radius + other.collision_radius
  end

  def update
    move
  end

  def move

  end

  def draw
    angle = angle()
    layers = 15
    layers.times do |i|
      mult = (layers-i).to_f/layers
      col = color(i)
      Gosu.translate(0, -i*5) do
        Gosu.rotate(angle, @x, @y) do
          shape(mult, col)  
        end
      end
    end

    draw_collision_circle
  end

  def draw_collision_circle
    # Gosu::Color.new(alpha, red, green, blue); alpha 128 = ~50% opacity
    color = Gosu::Color.new(128, 0, 128, 255)

    CIRCLE_SEGMENTS.times do |i|
      angle1 = 2 * Math::PI * i / CIRCLE_SEGMENTS
      angle2 = 2 * Math::PI * (i + 1) / CIRCLE_SEGMENTS

      Gosu.draw_triangle(
        @x, @y, color,
        @x + Math.cos(angle1) * @collision_radius, @y + Math.sin(angle1) * @collision_radius, color,
        @x + Math.cos(angle2) * @collision_radius, @y + Math.sin(angle2) * @collision_radius, color
      )
    end
  end

  def color(i)
    brightness = i*15+40
    col = Gosu::Color.new(255, 255, brightness, brightness)
  end

  def shape(mult, col)
    Gosu.draw_triangle(@x, @y - 175*mult, col, 
                        @x + 87*mult, @y + 50*mult, col, 
                        @x - 87*mult, @y + 50*mult, col)
  end

  def angle 
    angle = Gosu.milliseconds / 20 + @time_offset
  end

end



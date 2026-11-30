require 'gosu'
Gosu.enable_undocumented_retrofication
require_relative 'player.rb'
require_relative 'stacker.rb'
require_relative 'enemy.rb'

module View
  WIDTH = 640*2
  HEIGHT = 480*2
end

class Window < Gosu::Window
  def initialize
    super View::WIDTH, View::HEIGHT
    self.caption = "Tutorial Game"
    @player = Player.new
    @spawner = Spawner.new
    @bg = Bg.new
    @score = 0
    @font = Gosu::Font.new(30)
  end
  
  def update
    @spawner.update
    @player.update

    hit = @player.closest_collision(@spawner.enemies)
    if hit
      close
      return
    end

    @spawner.enemies.each do |e|
      if e.is_a?(LaserGate) && e.middle?(@player)
        @score += 1
        e.score
      end
    end
  end
  
  def draw
    @bg.draw
    @spawner.draw
    @player.draw

    @font.draw_text("Score: #{@score}", 20, 20, 1)
    @font.draw_text("interval: #{@spawner.interval}", 20, 50, 1)
  end
end

class Bg
  def draw 
    col = Gosu::Color.new(255, 30, 30, 30)
    Gosu.draw_rect(0, 0, View::WIDTH, View::HEIGHT, col)
  end
end

class Spawner
  attr_reader :enemies

  def initialize
    @interval = 2000
    @last_spawn = Gosu.milliseconds
    @enemies = []
  end

  def update
    if Gosu.milliseconds > @last_spawn+@interval
      @last_spawn = Gosu.milliseconds
      x = rand(1..3)
      if @interval > 200
        @interval -= 50

      end
      if x == 1
        @enemies << Enemy.new
      elsif x == 2
        @enemies << LaserGate.new
      else
        @enemies << LavaPillar.new
      end
    end

    def interval
      @interval
    end

    @enemies.each {|e| e.update}
    @enemies.reject! {|e| e.dead?}
  end

  def draw
    @enemies.each {|e| e.draw}
  end
end

Window.new.show

require 'ruby2d'

FRAME = 8
RECT_SIZE = 40
rectX = FRAME
rectY = -FRAME
BAR_SPEED = 10
GRID_COLS = 10
GRID_ROWS = 6
TARGET_SIZE = 50
TARGET_SPACING = 10
TARGET_OFFSET_Y = 50
ROW_COLORS = ['red', 'orange', 'yellow', 'green', 'blue', 'purple']

set title: "Bouncing Rectangle"
set width: 800, height: 600

targets = []
game_over = false
score = 0
lives = 3
started = false

grid_width = GRID_COLS * TARGET_SIZE + (GRID_COLS - 1) * TARGET_SPACING
target_offset_x = (Window.width - grid_width) / 2.0

GRID_COLS.times do |col|
    GRID_ROWS.times do |row|
        x = target_offset_x + col * (TARGET_SIZE + TARGET_SPACING)
        y = TARGET_OFFSET_Y + row * (TARGET_SIZE + TARGET_SPACING)
        color = ROW_COLORS[row % ROW_COLORS.length]
        targets << Square.new(x: x, y: y, size: TARGET_SIZE, color: color)
    end
end

bar = Rectangle.new(x: 100, y: 500, width: 100, height: 20, color: 'blue')

rect = Square.new(x: bar.x + bar.width / 2 - RECT_SIZE / 2, y: bar.y - RECT_SIZE - 10, size: RECT_SIZE, color: 'red')

win_text = Text.new(
    '',
    x: 0,
  y: Window.height / 2,
  size: 50,
    color: 'white'
)

score_text = Text.new(
    'Score: 0',
    x: 10,
    y: 10,
    size: 20,
    color: 'white'
)

lives_text = Text.new(
    'Lives: 3',
    x: Window.width - 80,
    y: 10,
    size: 20,
    color: 'white'
)

start_text = Text.new(
    'Press SPACE to start',
    x: Window.width / 2 - 120,
    y: Window.height / 2 - 50,
    size: 30,
    color: 'white'
)


update do

    if game_over == false and started

    rect.x += rectX 
    rect.y += rectY

    if rect.x > (Window.width - RECT_SIZE) or rect.x < 0 then
        rectX = -rectX
    end
    if rect.y < 0 then
        rectY = -rectY
    end

    if rect.y > Window.height then
        lives -= 1
        lives_text.text = "Lives: #{lives}"
        if lives <= 0 then
            game_over = true
            win_text.text = 'Game Over!'
            win_text.x = (Window.width - win_text.width) / 2.0
        else
            rect.x = bar.x + bar.width / 2 - RECT_SIZE / 2
            rect.y = bar.y - RECT_SIZE - 10
            rectX = FRAME
            rectY = -FRAME
            started = false
            start_text.text = 'Press SPACE to start'
        end
    end

    if rect.y + RECT_SIZE >= bar.y and rect.x + RECT_SIZE > bar.x and rect.x < bar.x + bar.width and rectY > 0 then
        rectY = -rectY
        rect.y = bar.y - RECT_SIZE

        hit_pos = (rect.x + RECT_SIZE / 2.0 - bar.x) / bar.width
        angle = (hit_pos - 0.5) * 2.0
        max_angle = 0.8
        angle = [angle, -max_angle, max_angle].sort[1]
        speed = Math.sqrt(rectX * rectX + rectY * rectY)
        rectX = angle * speed * 0.7
        rectY = -Math.sqrt(speed * speed - rectX * rectX)
    end

    targets.each do |target|
        if rect.x < target.x + TARGET_SIZE &&
           rect.x + RECT_SIZE > target.x &&
           rect.y < target.y + TARGET_SIZE &&
           rect.y + RECT_SIZE > target.y then
            target.remove
            targets.delete(target)
            score += 10
            score_text.text = "Score: #{score}"
            rectY = -rectY
            break
        end
    end

    # Vérifier si toutes les cibles sont détruites
    if targets.empty? then
        game_over = true
        win_text.text = 'You Won!'
        win_text.x = (Window.width - win_text.width) / 2.0
    end
end
end

on :key_held do |event|
    key = event.key
    case key
    when 'right'
        bar.x = bar.x + BAR_SPEED if bar.x + bar.width < Window.width
    when 'left'
        bar.x = bar.x - BAR_SPEED if bar.x > 0
    end
end

on :key_down do |event|
    if event.key == 'space' and not started and not game_over
        started = true
        start_text.text = ''
    end
end

show
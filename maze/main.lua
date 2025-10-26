CELL_SIZE = 50
CELL_PADDING = 10

function love.load()
    maze = {
        { ' ', ' ', ' ', ' ', ' ' },
        { ' ', '#', '#', '#', ' ' },
        { ' ', 'P', '#', ' ', ' ' },
        { ' ', '#', ' ', ' ', ' ' },
        { ' ', ' ', ' ', ' ', ' ' }
    }

    for col = 1, #maze do
        for row = 1, #maze[1] do
            if maze[col][row] == 'P' then
                player = { row, col }
            end
        end
    end
end

function love.draw()
    love.graphics.print("row=" .. player[2] .. " col=" .. player[1])
    for col = 1, #maze do
        for row = 1, #maze[col] do
            if maze[col][row] == '#' then
                love.graphics.setColor(100, 0, 0)
            elseif maze[col][row] == 'P' then
                love.graphics.setColor(0, 0, 255)
            else
                love.graphics.setColor(255, 255, 255)
            end

            love.graphics.rectangle('fill',
                (CELL_SIZE + CELL_PADDING) * row,
                (CELL_SIZE + CELL_PADDING) * col,
                CELL_SIZE,
                CELL_SIZE
            )
            love.graphics.setColor(255, 255, 255)
        end
    end
end

function love.update(dt)
    local playerCol = player[1]
    local playerRow = player[2]
    local dc = 0
    local dr = 0
    if love.keyboard.isDown("left") and isValidLocation(playerRow, playerCol - 1) then
        dc, dr = -1, 0
    elseif love.keyboard.isDown("right") and isValidLocation(playerRow, playerCol + 1) then
        dc, dr = 1, 0
    elseif love.keyboard.isDown("up") and isValidLocation(playerRow - 1, playerCol) then
        dc, dr = 0, -1
    elseif love.keyboard.isDown("down") and isValidLocation(playerRow + 1, playerCol) then
        dc, dr = 0, 1
    end
    maze[playerRow][playerCol], maze[playerRow + dr][playerCol + dc] = maze[playerRow + dr][playerCol + dc],
        maze[playerRow][playerCol]
    player[1], player[2] = player[1] + dc, player[2] + dr
end

function isValidLocation(row, col)
    return (1 <= row) and (row <= #maze[1])
        and (1 <= col) and (col <= #maze)
        and (maze[row][col] == ' ')
end

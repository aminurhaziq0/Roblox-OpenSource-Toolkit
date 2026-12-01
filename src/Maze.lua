-- Portable Lua/Luau maze generator, independent of Roblox services.
local Maze = {}

local function integer(n, min, max, label)
    assert(type(n) == "number" and n >= min and n <= max and n % 1 == 0,
        label .. " must be an integer between " .. min .. " and " .. max)
end

local directions = {
    {0, -1, "N", "S"}, {1, 0, "E", "W"},
    {0, 1, "S", "N"}, {-1, 0, "W", "E"},
}

function Maze.generate(width, height, seed)
    integer(width, 1, 100, "width")
    integer(height, 1, 100, "height")
    integer(seed, 1, 2147483646, "seed")
    local state = seed
    local function pick(n)
        state = (state * 16807) % 2147483647
        return state % n + 1
    end
    local cells = {}
    for y = 1, height do
        cells[y] = {}
        for x = 1, width do
            cells[y][x] = {N = true, E = true, S = true, W = true}
        end
    end
    local seen = {[1] = true}
    local stack = {{1, 1}}
    local function key(x, y) return (y - 1) * width + x end
    while #stack > 0 do
        local top = stack[#stack]
        local x, y = top[1], top[2]
        local choices = {}
        for _, d in ipairs(directions) do
            local nx, ny = x + d[1], y + d[2]
            if nx >= 1 and nx <= width and ny >= 1 and ny <= height
                and not seen[key(nx, ny)] then
                choices[#choices + 1] = d
            end
        end
        if #choices == 0 then
            stack[#stack] = nil
        else
            local d = choices[pick(#choices)]
            local nx, ny = x + d[1], y + d[2]
            cells[y][x][d[3]] = false
            cells[ny][nx][d[4]] = false
            seen[key(nx, ny)] = true
            stack[#stack + 1] = {nx, ny}
        end
    end
    -- Entrance and exit are exterior openings.
    cells[1][1].N = false
    cells[height][width].S = false
    return {width = width, height = height, seed = seed, cells = cells}
end

return Maze

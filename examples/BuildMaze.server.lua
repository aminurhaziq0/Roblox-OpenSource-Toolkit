-- Place this Script in ServerScriptService, alongside the Maze ModuleScript.
local Maze = require(script.Parent:WaitForChild("Maze"))
local width, height, seed = 12, 10, 2026
local cellSize, wallHeight, thickness = 12, 12, 1
local data = Maze.generate(width, height, seed)
local old = workspace:FindFirstChild("GeneratedMaze")
if old then
    assert(old:IsA("Model") and old:GetAttribute("MazeToolkit") == true,
        "GeneratedMaze already exists and was not created by this toolkit")
    old:Destroy()
end
local model = Instance.new("Model")
model.Name = "GeneratedMaze"
model:SetAttribute("MazeToolkit", true)
local function part(name, size, position)
    local p = Instance.new("Part")
    p.Name = name
    p.Anchored = true
    p.Size = size
    p.Position = position
    p.Material = Enum.Material.Concrete
    p.Parent = model
end
part("Floor", Vector3.new(width*cellSize+thickness, 1, height*cellSize+thickness),
    Vector3.new(width*cellSize/2, -0.5, height*cellSize/2))
for y = 1, height do
    for x = 1, width do
        local c = data.cells[y][x]
        local px, pz = (x-1)*cellSize, (y-1)*cellSize
        local function horizontal(z)
            part("Wall", Vector3.new(cellSize+thickness, wallHeight, thickness),
                Vector3.new(px+cellSize/2, wallHeight/2, z))
        end
        local function vertical(xx)
            part("Wall", Vector3.new(thickness, wallHeight, cellSize+thickness),
                Vector3.new(xx, wallHeight/2, pz+cellSize/2))
        end
        if c.N then horizontal(pz) end
        if c.W then vertical(px) end
        if x == width and c.E then vertical(px+cellSize) end
        if y == height and c.S then horizontal(pz+cellSize) end
    end
end
model.Parent = workspace
print("Generated maze with seed", seed)

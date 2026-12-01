-- From the repository root: lua tests/maze_test.lua
local Maze = dofile("src/Maze.lua")
local function check(w,h,seed)
    local m = Maze.generate(w,h,seed)
    local other = Maze.generate(w,h,seed)
    local seen, queue = {[1]=true}, {{1,1}}
    local edges = 0
    local dirs = {{0,-1,"N","S"},{1,0,"E","W"},{0,1,"S","N"},{-1,0,"W","E"}}
    for y=1,h do
        for x=1,w do
            local c=m.cells[y][x]
            for _,d in ipairs(dirs) do
                local nx,ny=x+d[1],y+d[2]
                assert(c[d[3]]==other.cells[y][x][d[3]],"seed is not deterministic")
                if nx>=1 and nx<=w and ny>=1 and ny<=h then
                    assert(c[d[3]]==m.cells[ny][nx][d[4]],"asymmetric wall")
                    if not c[d[3]] then edges=edges+1 end
                else
                    local opening=(x==1 and y==1 and d[3]=="N")
                        or (x==w and y==h and d[3]=="S")
                    assert(c[d[3]]==not opening,"incorrect boundary")
                end
            end
        end
    end
    local i=1
    while i<=#queue do
        local x,y=queue[i][1],queue[i][2]
        for _,d in ipairs(dirs) do
            local nx,ny=x+d[1],y+d[2]
            local k=(ny-1)*w+nx
            if nx>=1 and nx<=w and ny>=1 and ny<=h and not seen[k]
                and not m.cells[y][x][d[3]] then
                seen[k]=true
                queue[#queue+1]={nx,ny}
            end
        end
        i=i+1
    end
    assert(#queue==w*h,"unreachable cells")
    assert(edges/2==w*h-1,"maze is not a spanning tree")
end
for _,s in ipairs({1,42,2026,2147483646}) do
    for _,size in ipairs({{1,1},{1,20},{20,1},{12,10},{100,100}}) do
        check(size[1],size[2],s)
    end
end
assert(not pcall(Maze.generate,0,2,1))
assert(not pcall(Maze.generate,2,2,0))
assert(not pcall(Maze.generate,2.5,2,1))
print("20 maze cases and 3 invalid input cases passed")

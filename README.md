# Roblox Open-Source Toolkit

Early-stage, community-oriented toolkit for Roblox creators. The first module generates deterministic rectangular mazes using iterative randomized depth-first search.

## Available now

- Portable Lua/Luau maze generator with a reproducible integer seed.
- Configurable grid of 1–100 cells per axis.
- Connected, acyclic passages and two boundary openings.
- Roblox Studio example that builds anchored walls and a floor.
- Automated core tests for connectivity, wall symmetry, reproducibility, boundaries and invalid inputs.

This is an initial implementation, not an established package. No adoption or performance metrics are claimed. Rooms, Blender integration, blueprint exports, and advanced automation are planned ideas, not current features.

## Roblox Studio setup

1. Open a test place in Roblox Studio.
2. Create a ModuleScript named `Maze` in ServerScriptService. Replace its contents with [src/Maze.lua](src/Maze.lua).
3. Create a Script named `BuildMaze` beside it. Paste [examples/BuildMaze.server.lua](examples/BuildMaze.server.lua).
4. Press Play. A model named GeneratedMaze appears in Workspace during the play session.
5. Change width, height, seed and cellSize in the example to experiment. For example, a 12 × 10 grid with 12-stud cells occupies about 144 × 120 studs, excluding wall thickness.

The example generates geometry at runtime; stopping Play discards runtime changes. It is not a Studio plugin and does not provide persistent editing, spawn logic, monsters, textures, lights or room generation. Try small grids before increasing size; large grids can create thousands of parts.

## API

```lua
local data = Maze.generate(12, 10, 2026)
print(data.cells[1][1].N) -- false: north entrance is open
```

Each cell contains N, E, S and W booleans. True means a wall is present. Coordinates are 1-based: cells[y][x]. Width and height must be integers 1–100; seed must be an integer 1–2147483646.

## Core tests

From the repository root with Lua 5.4 installed:

```sh
lua tests/maze_test.lua
```

These tests target the portable generator only; Roblox geometry requires a separate Studio playtest.

## Roadmap (proposed)

- Month 1: Studio playtesting, bug fixes and examples.
- Month 2: Room and corridor layouts.
- Month 3: Pathfinding utilities and optional loops.
- Month 4: Blueprint export.
- Month 5: Studio editing workflow and performance experiments.
- Month 6: Documentation, contributor feedback and release preparation.

Contributions and reproducible bug reports are welcome. Please test changes and describe how to reproduce issues. 

## License

MIT; see LICENSE.

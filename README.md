# 2D Platformer Game

[![Godot Engine](https://img.shields.io/badge/Godot-4.3-blue.svg)](https://godotengine.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A simple yet engaging 2D platformer game built with Godot Engine 4.3. Control a character to run, jump, collect coins and keys, and avoid hazards in tile-based levels. Features smooth animations, responsive controls, and a modular design for easy expansion.

## Features

- **Smooth Player Movement**: Responsive running and jumping with animated sprites.
- **Collectibles**: Gather coins for scoring and keys for progression.
- **Hazards**: Kill zones that reset progress upon contact.
- **Dynamic UI**: Real-time display of collected coins and keys.
- **Tile-Based Levels**: Procedurally designed levels with animated tiles.
- **Modular Architecture**: Reusable scenes and scripts for easy maintenance and expansion.

## Installation

### Prerequisites

- [Godot Engine 4.3](https://godotengine.org/download/) or compatible version.

### Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/Jars44/game-dev.git
   cd game-dev
   ```

2. Open Godot Engine and import the project.
3. Run the main scene: `scenes/run.tscn`.

### Exporting

Use Godot's built-in export feature to build for your platform. Refer to the [official documentation](https://docs.godotengine.org/en/stable/tutorials/export/index.html) for details.

## How to Play

- **Move**: Arrow keys or left stick.
- **Jump**: Spacebar or A button.
- **Objective**: Collect coins and keys while avoiding hazards.

### Gameplay Mechanics

- **Coins**: Increase your score.
- **Keys**: Unlock areas (future feature).
- **Hazards**: Reset to checkpoint on contact.

## Project Structure

```text
game-dev/
├── assets/          # Sprites, tilesets, and other assets
├── scenes/          # Game scenes (.tscn files)
├── scripts/         # GDScript files
├── project.godot    # Godot project file
└── README.md
```

### Key Scripts

- `player.gd`: Handles player movement and physics.
- `controller.gd`: Manages game state and collectibles.
- `coin.gd` / `key.gd`: Collectible logic.
- `kill_zone.gd`: Hazard detection and respawn.

## Development

### Running Tests

- Playtest manually in Godot.
- Check console for errors.
- Use Godot's debugger for issues.

### Contributing

1. Fork the repo.
2. Create a feature branch.
3. Commit changes.
4. Push and open a PR.

Follow Godot's coding standards and test thoroughly.

## Troubleshooting

- **Assets not loading?** Ensure paths are correct after renaming directories.
- **Script errors?** Check Godot console for details.
- **Performance issues?** Optimize sprites and reduce active nodes.

## License

MIT License - see [LICENSE](LICENSE) for details.

## Author

[Dea Afrizal](https://github.com/deaafrizal) | Maintained by [Jars44](https://github.com/Jars44)

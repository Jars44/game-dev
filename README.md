# 2D Platformer Game

> **Exploration Project**
>
> This repository is a personal exploration project. I built it to try ideas out and learn in public, so expect unfinished edges and changing directions. It is not maintained as a finished product.

[![Godot Engine](https://img.shields.io/badge/Godot-4.3-blue.svg)](https://godotengine.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## Description

This is a 2D platformer built with Godot Engine 4.3 where a character runs and jumps through tile-based levels, collects coins and keys, and avoids hazards in kill zones that reset progress on contact. It includes animated player sprites for idle, jump, and run states, a world tileset, and a user interface that shows collected coins and keys in real time. This project started from [Dea Afrizal](https://github.com/deaafrizal)'s project as inspiration and source material.

## Project Contents

- `assets/`: Player sprite frames for idle, jump, and run states under `assets/character/player/`, coin and key images under `assets/collection/`, and the world tileset at `assets/tileset/world_tileset.png`.
- `scenes/`: Game scenes, including the main scene `run.tscn`, plus `coin.tscn`, `coin_ui.tscn`, `key.tscn`, and `key_ui.tscn`.
- `script/`: GDScript files for player movement and physics in `player.gd`, game state and collectibles in `controller.gd`, collectible logic in `coin.gd` and `key.gd`, hazard detection in `kill_zone.gd`, coin and key display in `coin_ui.gd` and `key_ui.gd`, and tile handling in `tile_map_layer.gd`.
- `scripts/`: GDScript files used by the project, including `controller.gd` loaded as an autoload and `tile_map_layer.gd` for the tile map layer.
- `project.godot`: Godot project configuration for version 4.3 with the `GL Compatibility` renderer, main scene `scenes/run.tscn`, and project icon `icon.svg`.
- `icon.svg`: Project icon referenced in `project.godot`.
- `.github/`: Pull request template for contributors.
- `CONTRIBUTING.md`: How to clone the project, make changes, and open a pull request.
- `CODE_OF_CONDUCT.md`: Behaviour expected in issues, pull requests, and discussions, and how to report incidents.
- `SECURITY.md`: How to report a security problem privately, and a note that this project is not intended for production use.
- `LICENSE`: MIT License text for this project.

## Project Structure

```text
game-dev/
├── .gitattributes
├── .github/
├── .gitignore
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
├── README.md
├── SECURITY.md
├── assets/
├── icon.svg
├── icon.svg.import
├── project.godot
├── scenes/
├── script/
└── scripts/
```

## Running the Project

Prerequisites: Godot 4.3.

Download Godot from https://godotengine.org/download/ or a compatible version. Clone the repository and open `project.godot` in Godot, import the project, and run the main scene at `scenes/run.tscn`. Then press play or run in Godot to start the game.

```bash
git clone https://github.com/Jars44/game-dev.git
cd game-dev
```

Move with the arrow keys or the left stick. Jump with the spacebar or the A button. The objective is to collect coins and keys while avoiding hazards, and coins increase your score while keys are meant to unlock areas in a future version. Playtest manually in Godot and check the console for errors if something goes wrong. To build for another platform, use the built-in export feature in Godot and refer to the [official documentation](https://docs.godotengine.org/en/stable/tutorials/export/index.html) for details.

## Credits

- Original project: [Dea Afrizal](https://github.com/deaafrizal). This project started from his project as inspiration and source material.
- Maintainer: [Jars44](https://github.com/Jars44).

[Dea Afrizal](https://github.com/deaafrizal) | Maintained by [Jars44](https://github.com/Jars44)

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for the full text.

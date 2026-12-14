# 2D Platformer Game

> **Exploration Project**
>
> This repository is a personal exploration project. I built it to try ideas out and learn in public, so expect unfinished edges and changing directions. It is not maintained as a finished product.

[![Godot Engine](https://img.shields.io/badge/Godot-4.3-blue.svg)](https://godotengine.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## Description

This is a 2D platformer built with Godot Engine 4.3. The player runs and jumps across a tile-based level, collects coins placed around the level, picks up a key, and avoids falling into the kill zone at the bottom of the screen. Sprite frames switch between idle, run, and jump states as the player moves, and a heads-up display shows the current coin and key counts.

Falling into the kill zone resets both counters, shows every coin and key again, counts down 3, 2, 1, and moves the player to the respawn point. There are no enemies and no goal scene in the current code. Picking up the key increments the key counter, and the gate removal code is unfinished. This project started from [Dea Afrizal](https://github.com/deaafrizal)'s project as inspiration and source material.

## Project Contents

- `project.godot`: Godot project file with recorded project name `game-dev-by-dea_afrizal`, main scene `res://scenes/run.tscn`, features `4.3` and `GL Compatibility`, icon `res://icon.svg`, viewport size 1280 by 720, 2D gravity 2200.0, canvas texture filter 0, `gl_compatibility` rendering on desktop and mobile, autoload `Controller` from `res://scripts/controller.gd`, and input actions `ui_left`, `ui_right`, `ui_up`, and `ui_down` bound to arrow keys, joypad buttons, and joypad axes with deadzone 0.5.
- `scenes/run.tscn`: Main scene. Its root is a `Node2D` holding a scaled `TileMapLayer` built from `assets/tileset/world_tileset.png`, the player character with animated sprites and a following camera, a canvas layer with the countdown label and both counter labels, a kill zone along the bottom of the level, 8 coin instances with ids `coin_1` to `coin_8`, and 1 key instance with id `key_1`. It also connects the player `Timer` timeout and the kill zone `area_entered` signal to player methods that do not exist in `player.gd`.
- `scenes/coin.tscn`: Reusable coin scene with a `Node2D` root, an `AnimatedSprite2D` using `assets/collection/Coin.png`, and an `Area2D` with a collision shape. The script is `scripts/coin.gd` and the exported `coin_id` is set on each instance in the main scene.
- `scenes/key.tscn`: Reusable key scene with a `Node2D` root, an `AnimatedSprite2D` using `assets/collection/Key.png` in animation `key`, and an `Area2D` with a collision shape. The script is `scripts/key.gd` and the exported `key_id` is set on the instance in the main scene.
- `scenes/coin_ui.tscn`: Small `Control` scene with one `Label` running `scripts/coin_ui.gd`. The label starts empty until the first coin signal arrives.
- `scenes/key_ui.tscn`: Small `Control` scene with one `Label` running `scripts/key_ui.gd`. The label starts empty until the first key signal arrives.
- `scenes/key33B2.tmp`, `scenes/run9E24.tmp`, `scenes/runD1CB.tmp`: Editor temp files tracked in the repository. They are leftovers from editing sessions and are not scenes to open in Godot.
- `scripts/player.gd`: Player movement script used by the main scene. It sets horizontal speed from the `ui_left` and `ui_right` axis at speed 350.0, applies gravity while airborne, jumps with velocity -850.0 when `ui_accept` is pressed on the floor, flips sprite horizontally when moving left, plays the `run`, `idle`, and `jump` animations, and calls `move_and_slide()`. It also defines `reset_player()` and a `collect_key()` helper that nothing calls. That helper sets `has_key` on the tile map layer and calls a `remove_collision()` method that the active tile map script does not define.
- `scripts/controller.gd`: Autoload script that holds the coin and key counters plus the `collected_coins` and `collected_keys` id lists. `add_coin()` and `add_key()` ignore ids that were already collected, increment the matching counter, and emit `my_coin` or `my_key`. `reset_progress()` returns both counters to 0, clears both id lists, and emits both signals again.
- `scripts/coin.gd`: Coin pickup script. The coin adds itself to the `coins` group on ready. When a body named `player` enters its area, it reports its `coin_id` to `Controller.add_coin()` and hides itself.
- `scripts/key.gd`: Key pickup script. The key adds itself to the `keys` group on ready. When a body named `player` enters its area, it reports its `key_id` to `Controller.add_key()` and hides itself.
- `scripts/kill_zone.gd`: Hazard script attached to the kill zone in the main scene. When the player body enters, it resets progress through `Controller`, shows all coins and keys again, stops the player briefly while a countdown label counts 3, 2, 1 at one second per number, moves the player to the exported `respawn_position` of Vector2(661, 420), and turns monitoring back on after a short wait.
- `scripts/coin_ui.gd`: Label script connected to the `my_coin` signal on ready. It writes `coin didapatkan:` followed by the current coin count as label text.
- `scripts/key_ui.gd`: Label script connected to the `my_key` signal on ready. It writes `kunci didapatkan:` followed by the current key count as label text.
- `scripts/tile_map_layer.gd`: Tile map script used by the main scene. It only declares the exported `gate_position` of Vector2(248, -703.5) in the active `scripts/` copy, which matches the gate collision shape under the tile map layer in `run.tscn`.
- `script/`: A second copy of the same GDScript files that an earlier version of the project used. The tracked temp scenes in `scenes/` still point at this folder, but no `.tscn` scene and no autoload setting references it. All `.tscn` scene script references and the `Controller` autoload point at `scripts/` instead. The copies differ in three places: `script/key.gd` exports a `player` reference that the active copy lacks, `script/player.gd` lacks the `collect_key()` helper, and `script/tile_map_layer.gd` defines `has_key` plus a `remove_collision()` stub that only assigns a local `layer` value of 4.
- `assets/character/player/idle/`: 26 PNG frames numbered 1 to 26, used for the `idle` animation.
- `assets/character/player/run/`: 14 PNG frames numbered 1 to 14, used for the `run` animation.
- `assets/character/player/jump/`: 4 PNG frames numbered 1 to 4, used for the `jump` animation.
- `assets/collection/`: `Coin.png` for the coin sprite and `Key.png` for the key sprite. Each PNG has a matching `.import` file next to it. The repository contains no audio files.
- `assets/tileset/world_tileset.png`: Tileset image used by the tile map layer in the main scene, with a matching `.import` file.
- `icon.svg`: Project icon referenced in `project.godot`, with `icon.svg.import` beside it.
- `.gitignore`: Ignores the `.godot/` folder and the `/android/` folder.
- `.gitattributes`: Normalizes line endings for text files with `* text=auto eol=lf`.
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

Download Godot from https://godotengine.org/download/ or a compatible version. Clone the repository, then open `project.godot` in the Godot project manager or the editor and import the project. The project opens with `scenes/run.tscn` set as the main scene, so press play or run in Godot to start there.

```bash
git clone https://github.com/Jars44/game-dev.git
cd game-dev
```

Controls come from the input actions in `project.godot` and from the checks in `scripts/player.gd`:

- Move left: `ui_left`, bound to the left arrow key, joypad button 13, and the left stick pushed left on axis 0.
- Move right: `ui_right`, bound to the right arrow key, joypad button 14, and the left stick pushed right on axis 0.
- Jump: the `ui_accept` action while the player is on the floor. This action is not redefined in `project.godot`, so the default Godot mapping for `ui_accept` applies. Earlier documentation listed the spacebar or the A button for this action.
- `ui_up` and `ui_down` are defined in `project.godot` with the up and down arrow keys, joypad buttons 11 and 12, and vertical left stick movement on axis 1. No script reads them at the moment.

The objective is to run and jump through the tile level, collect the 8 coins and the 1 key, and stay out of the kill zone. Coin ids `coin_1` to `coin_8` and key id `key_1` stop the counters from counting the same pickup twice. Falling into the kill zone resets both counters, shows the coins and key again, runs the 3, 2, 1 countdown, and respawns the player at Vector2(661, 420). Collecting the key only increments the key counter in the active code. The gate collision shape sits at the exported `gate_position`, and removing it is unfinished work described under Project Contents. Playtest manually in Godot and check the console for errors if something goes wrong. To build for another platform, use the built-in export feature in Godot and refer to the [official documentation](https://docs.godotengine.org/en/stable/tutorials/export/index.html) for details.

## Credits

- Original project: [Dea Afrizal](https://github.com/deaafrizal). This project started from his project as inspiration and source material.
- Maintainer: [Jars44](https://github.com/Jars44).

[Dea Afrizal](https://github.com/deaafrizal) | Maintained by [Jars44](https://github.com/Jars44)

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for the full text.

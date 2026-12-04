# 2D Platformer Tutorial (Godot 4)

A small 2D pixel-art platformer made with **Godot 4.5**, used as the base project for a beginner game development workshop. It is based on Brackeys' [Godot beginner tutorial](https://youtu.be/LOhfqjmasi0), with an added player state machine.

You play a little knight who runs and jumps across platforms, collects coins and avoids slimes. Falling off the level or touching a slime makes you die and the level restarts.

## What you will learn

This project covers the basics of making a 2D game in Godot:

- Scenes and nodes, and how to reuse a scene (coins, slimes, platforms)
- Moving a character with `CharacterBody2D`: gravity, running and jumping
- A simple **state machine** for the player (Idle / Run / Jump)
- Sprite animations with `AnimatedSprite2D`
- Building a level with a `TileMap`
- Detecting collisions with `Area2D` (coins, kill zones)
- Enemy movement using `RayCast2D` to turn around at walls
- Moving platforms with `AnimationPlayer`
- Keeping score and updating a UI `Label`
- Background music with an autoload (a scene that stays loaded between levels) and sound effects
- Restarting the level with a slow-motion death effect

## Requirements

- **Godot Engine 4.5** (the standard version, not .NET/C#). Download it from https://godotengine.org/download
- Git (optional, only needed to clone the project)

No other tools or plugins are needed. The `addons/godot-git-plugin` folder is an optional editor plugin for Git. You can ignore it.

## Getting started

1. **Get the project**
   ```bash
   git clone https://github.com/hadirKad/2d-game-tutorial.git
   ```
   Or on GitHub, click **Code > Download ZIP** and unzip it.

2. **Open it in Godot**
   - Start Godot and click **Import** in the Project Manager.
   - Select the `project.godot` file in the project folder, then click **Import & Edit**.
   - The first import can take a few seconds while Godot processes the assets.

3. **Run the game**
   - Press **F5** or click the ▶ **Run Project** button in the top right corner.
   - The main scene is `scenes/game.tscn`.

## Controls

| Action     | Keyboard                                | Gamepad                         |
|------------|-----------------------------------------|---------------------------------|
| Move left  | `←` or `A` (`Q` on an AZERTY keyboard)  | D-pad left / left stick         |
| Move right | `→` or `D`                              | D-pad right / left stick        |
| Jump       | `Space`                                 | Top face button / stick up      |

You can change the controls in **Project > Project Settings > Input Map**.

## Project structure

```
2d-game-tutorial/
├── project.godot          # Project settings (main scene, input map, autoloads)
├── assets/
│   ├── fonts/             # Pixel font used for the labels
│   ├── music/             # Background music
│   ├── sounds/            # Sound effects (coin, jump, hurt, ...)
│   └── sprites/           # Character, enemy, coin and tileset images
├── scenes/
│   ├── game.tscn          # Main level: player, tilemap, coins, enemies, platforms
│   ├── player.tscn        # The knight (player character)
│   ├── coin.tscn          # Collectible coin
│   ├── slim.tscn          # Slime enemy
│   ├── platform.tscn      # Platform (can be static or moving)
│   ├── kill_zone.tscn     # Invisible area that kills the player
│   └── music.tscn         # Background music player (autoload)
└── scripts/
    ├── player.gd          # Gravity, movement, jump, sprite flip
    ├── game_manager.gd    # Score counting and score label
    ├── coin.gd            # Adds a point and plays the pick-up animation
    ├── kill_zone.gd       # Slow motion on death, then reloads the level
    ├── slim.gd            # Slime patrols left and right
    └── states/            # Player state machine
        ├── state.gd       # Base State class (enter / update / exit)
        ├── idle.gd
        ├── run.gd
        └── jump.gd
```

## How it works

### Player and state machine
`player.gd` handles physics: it applies gravity, reads the input, sets the velocity and calls `move_and_slide()`. The player's animation is handled by a small state machine in `scripts/states/`:

- **Idle**: plays the `idle` animation. Switches to Run when the player moves, or to Jump when the player leaves the ground.
- **Run**: plays the `run` animation. Switches back to Idle when the player stops.
- **Jump**: plays the `jump` animation. Switches back to Idle when the player lands.

Every state extends the base `State` class and implements `enter()`, `update(delta)` and `exit()`. The player calls `change_state()` to switch between them.

### Coins and score
Each coin is an `Area2D`. When the player touches it, it calls `add_point()` on the `GameManager` node (found with the `%GameManager` unique name), which updates the score label.

### Dying
A `killZone` is an `Area2D`. One sits under the level and every slime has its own. When the player enters it, the game slows down (`Engine.time_scale = 0.5`), the player's collision is removed so they fall through the floor, and a timer reloads the scene.

### Enemies
Slimes move horizontally. Two `RayCast2D` nodes detect walls on the left and right, and the slime turns around when one of them hits something.

## Workshop ideas

Once the game runs, try some of these changes:

- Change `SPEED` and `JUMP_VELOCITY` in `player.gd` and see how the game feels
- Add more coins, platforms or slimes to `game.tscn`
- Play the `jump.wav` or `coin.wav` sound when the player jumps or picks up a coin
- Add a double jump
- Add a new state to the state machine (for example **Fall** or **Hurt**)
- Use the purple slime sprite (`slime_purple.png`) to make a faster enemy
- Show a "You win" screen when all coins are collected

## Exporting the game

To build a playable `.exe`, go to **Project > Export**, choose the **Windows Desktop** preset, and click **Export Project**. Godot may ask you to download the export templates first.

Exported builds (`*.exe`, `*.pck`) are ignored by Git and should not be committed.

## Credits

- Based on the tutorial [How to make a Video Game - Godot Beginner Tutorial](https://youtu.be/LOhfqjmasi0) by **Brackeys**. Watch it if you want a step-by-step video version of this project.
- Sprites, music, sounds and font: [Brackeys Platformer Bundle](https://brackeysgames.itch.io/brackeys-platformer-bundle). Check the license on that page before reusing the assets in your own projects.
- Game engine: [Godot Engine](https://godotengine.org)

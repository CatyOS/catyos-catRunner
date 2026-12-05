# Simple Cat Runner (Godot 4)

A minimal endless runner built with a `SubViewport` setup, featuring the animated Black Cat sprite sheets (`Black-Idle.png` and `Black-Run.png`).

## How to Open & Run
1. Open **Godot 4.3+** (works in 4.2+ as well).
2. Click **Import** and select `project.godot`.
3. Press **F5** (Play) to run the game.
   - **Jump**: `Space`, `W`, `Up Arrow`, or **Left Mouse Click**
   - **Restart** (on Game Over): `Space` or `R`

## Project Structure
- `scenes/main.tscn` — Root scene with `SubViewportContainer` -> `SubViewport` (960x540) + HUD overlay.
- `scenes/game_world.tscn` — The 2D game world (ground line, cat, obstacle spawner). Open this scene to edit positions, colors, and layout directly in the 2D Viewport.
- `scenes/player_cat.tscn` — The player character (`CharacterBody2D`) with `AnimatedSprite2D` (`run`, `jump`, and `idle` animations).
- `scenes/obstacle.tscn` — Simple obstacle (`Area2D`) that moves left across the line.
- `assets/cat/` — `Black-Idle.png` (12 frames, 48x48) and `Black-Run.png` (6 frames, 48x48).

## Screenshots

### Gameplay
![Gameplay screenshot](screenshorts/image.png)

### Godot editor
![Godot editor screenshot](screenshorts/image%20copy.png)

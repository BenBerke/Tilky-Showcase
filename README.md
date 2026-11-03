# Tilky Showcase

Eleven short example levels for [Tilky Engine](https://github.com/BenBerke/Tilky-Engine), each introducing one feature.

Most of what happens in these levels is built with **events and dispatches**, in the inspector, with no code: doors, keys, lifts, buttons, coins, sound pads, exits and hints. An event is something that happens, and a dispatch is what it does. Lua scripts are used only for what events don't do, such as the time of day and shooting. Those scripts are fully commented.

| Level | Shows | Built with |
|---|---|---|
| 01 First Steps | Walking, running, stairs, jumping, a springboard | Entity Collide, Change Velocity, flow steps |
| 02 Doors and Keys | Doors, a locked door and its key | Make Door, locks, Change Tag |
| 03 Moving Floors | A lift and a button that raises a step | Make Lift, Move To Height |
| 04 Lighting | Flickering, switchable and colour-changing lights | Light Effect, Set Light, Receive Ray, a level variable |
| 05 Collectibles | Coins, a HUD counter, a gate | A level variable, Show Variable, Condition Met |
| 06 Flipbook Animation | Animated sprites and flipbook frame events | Scripts: `Beacon`, `Lever` |
| 07 Sound | 3D sound, a radio, sound pads | Play Sound, Set Field; script: `Radio` |
| 08 Open Sky | Skybox and time of day | Script: `TimeOfDay` |
| 09 Target Practice | Mouse input and raycasts | Scripts: `Shooter`, `Target`, `TargetCounter` |
| 10 Room Over Room | One sector with two stacked storeys | Script: `StoreyDisplay` |
| 11 3D Models | Model components (.glb) | Scripts: `Turntable`, `ModelCycler` |

## See how it's built

Open a level in the 2D editor. Comments pinned to the map name the events and dispatches behind each object. Select that object and open **Events** and **Dispatches** in its inspector. Level variables such as `Coins` are in **World Settings**.

## Install

1. Download `Tilky_Showcase-<version>.zip` from [Releases](../../releases).
2. Extract it into `Documents/Tilky Engine/Projects/`, so you get `Projects/Tilky Showcase/project.tilky`.
3. Open the project from the Tilky launcher, then press Play. Each level's exit loads the next one.

`Assets/New Assets/README_.txt` explains the controls and how to export a game.

Requires Tilky Engine 2.0.0 or newer, because the levels use the current level format and events.

## Credits

All art and sound is CC0 (Kenney, ambientCG, Poly Haven). See `Assets/New Assets/CREDITS.txt`.

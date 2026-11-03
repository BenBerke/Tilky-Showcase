SHOWCASE LEVELS
===============

Eleven short levels, each introducing one Tilky feature. Each level's exit
loads the next one; the last goes back to the first. Every level has its own
folder with its level file (.bson) and art. "Shared" holds the textures and
the scripts more than one level uses.

Most of the gameplay is built with events and dispatches, in the inspector.
Open a level in the 2D editor: comments pinned to the map say which events
and dispatches to look at. Scripts do only what events don't do.

  01 First Steps          Player Controller: walk, run, stairs, jump, a springboard
                          Events: Entity Collide, Change Velocity, Set Sprite, a flow step
  02 Doors and Keys       Doors as sectors that move their ceiling, a locked door, a key
                          Events: Make Door, a locked Door dispatch, Change Tag, Set Field
  03 Moving Floors        A lift and a button that raises a step
                          Events: Make Lift, Move To Height, Max Triggers
  04 Lighting             Flickering, switchable and colour-cycling sector lights
                          Events: Light Effect, Set Light in a ring of flow steps, Receive Ray
  05 Collectibles         Coins, a HUD counter, a gate that opens when all are found
                          Events: a level variable, Show Variable, Condition Met
  06 Flipbook Animation   Animated torches, spinning coins, a beeping beacon, a lever
                          Scripts: Beacon.lua and Lever.lua (flipbook frame events)
                          Animations: the .fpk files in "Animations"
  07 Sound                3D positional hum, a radio, sound pads
                          Events: Play Sound and Set Field on the pads
                          Scripts: Radio.lua (stopping and changing pitch)
  08 Open Sky             Equirectangular skybox, time of day, parent sectors
                          Scripts: TimeOfDay.lua
  09 Target Practice      Mouse input and raycast shooting
                          Scripts: Shooter.lua, Target.lua, TargetCounter.lua
  10 Room Over Room       One sector with two storeys stacked on top of each other
                          Scripts: StoreyDisplay.lua (sector:GetFloor(i), floorCount)
  11 3D Models            Furniture, cars on turntables, a model swapper, a garden
                          Scripts: Turntable.lua, ModelCycler.lua
                          Models: the .glb files in "Models"

Shared scripts (Shared/Scripts):
  LevelIntro.lua   fades the level title out after a few seconds
  Prompt.lua       the "Press E to ..." message other scripts call into
  Bob.lua          floats the keys and coins up and down
  GlowPulse.lua    makes the exit's glow fade in and out

How to play and export: README_.txt

Controls: WASD move, mouse look, Shift run, Space jump, E use,
F (beacon in 06), R (radio speed in 07), 1/2/3 (time of day in 08),
left mouse button (shoot in 09).

Art and sound credits: CREDITS.txt

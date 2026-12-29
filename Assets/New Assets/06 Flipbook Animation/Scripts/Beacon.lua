-- Beacon.lua
-- Press F near the warning light to make it blink faster.
--
-- The blinking and the beeps need no code. The entity's Flipbook plays
-- beacon_blink.fpk (two frames, "on" and "off", looping), and the "on" frame
-- calls this entity's Beep dispatch, a Play Sound. So the sound always stays
-- in time with the picture, whatever speed the flipbook plays at.
--
-- Attach to: an entity with a Transform, a Sprite and a Flipbook.
--
-- Shows: changing a flipbook's speed.

public Key fasterKey = Key.F  -- press F near the beacon to make it blink faster
public number useRange = 160

local player

function Start()
    player = Game.FindEntity("Player")
end

function Update()
    if player == nil then return end

    -- speed 1 = the flipbook's own timing, 2 = twice as fast. Cycle 1 -> 2 -> 4 -> 1.
    if Input.GetKeyDown(fasterKey) and entity.transform:DistanceTo(player) <= useRange then
        local speed = entity.flipbook.speed * 2
        if speed > 4 then speed = 1 end
        entity.flipbook.speed = speed
    end
end

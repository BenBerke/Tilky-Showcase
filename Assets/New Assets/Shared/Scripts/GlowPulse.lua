-- GlowPulse.lua
-- Makes the exit's glow slowly fade in and out. Loading the next level is an
-- event on the same entity.
--
-- Attach to: any entity with a Sprite.
--
-- Shows: a small script working alongside events, and animating a colour.

public number pulseSpeed = 3   -- how fast the glow "breathes"

local time = 0

function Update()
    -- math.sin goes smoothly between -1 and 1, so the alpha goes between
    -- 0.5 and 1.
    time = time + GameTime.deltaTime
    local alpha = 0.75 + 0.25 * math.sin(time * pulseSpeed)

    local c = entity.sprite.color
    entity.sprite.color = Vector4(c.x, c.y, c.z, alpha)
end

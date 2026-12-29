-- Bob.lua
-- Floats an entity gently up and down. The keys and coins use it. Everything
-- else they do, such as being picked up, is built with events.
--
-- Attach to: any entity with a Transform.
--
-- Shows: a small script working alongside events, for the kind of smooth
-- movement that events don't do.

public number bobHeight = 8
public number bobSpeed = 3

local baseHeight = 0
local time = 0

function Start()
    baseHeight = entity.transform.position.y
    -- Start at a random point, so that several of them don't move in step.
    time = mathT.RandomF(0, 6.28)
end

function Update()
    time = time + GameTime.deltaTime
    entity.transform.position.y = baseHeight + bobHeight * (0.5 + 0.5 * math.sin(time * bobSpeed))
end

-- Orbit.lua
-- Moves an entity around the place it starts at, in a circle or an oval. The
-- lamps in levels 12 and 13 use it, so you can watch the light and the
-- shadows change while you stand still.
--
-- Attach to: any entity with a Transform.
--
-- Shows: moving an entity along a path with math.cos and math.sin.

public number radiusX = 96         -- how far it goes east and west
public number radiusZ = 96         -- how far it goes north and south
public number secondsPerRound = 8
public number startAngle = 0       -- in degrees

local centre
local angle = 0

function Start()
    centre = entity.transform.position
    angle = math.rad(startAngle)
end

function Update()
    -- 2 * pi is a whole round.
    angle = angle + 2 * math.pi / secondsPerRound * GameTime.deltaTime
    entity.transform.position = centre + Vector3(math.cos(angle) * radiusX, 0, math.sin(angle) * radiusZ)
end

-- BodyAnimator.lua
-- Plays the robot's clips to fit what the player is doing: standing, walking,
-- running or in the air.
--
-- The Player Controller can do this by itself for a Sprite with a Flipbook
-- (its Animations section). For a 3D model a small script like this one does it.
--
-- Attach to: the player. It needs a Model, a Model Animation with the clips
-- Idle, Walk, Run and Jump in its list, and a Rigidbody.
--
-- Shows: modelAnimation:Play, and choosing a clip from the speed.

public number walkAbove = 10    -- faster than this, in units a second, is walking
public number runAbove = 290    -- and faster than this is running
public number airSeconds = 0.1  -- steps and small bumps don't count as a jump

local inAir = 0

function Update()
    local body = entity.rigidbody
    if body.isGrounded then inAir = 0 else inAir = inAir + GameTime.deltaTime end

    local v = body.velocity
    local speed = math.sqrt(v.x * v.x + v.z * v.z) -- without going up and down

    local clip = "Idle"
    if inAir > airSeconds then clip = "Jump"
    elseif speed > runAbove then clip = "Run"
    elseif speed > walkAbove then clip = "Walk" end

    -- Playing the clip that is already on doesn't start it over.
    entity.modelAnimation:Play(clip)
end

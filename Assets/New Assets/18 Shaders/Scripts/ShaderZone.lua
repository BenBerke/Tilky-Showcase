-- ShaderZone.lua (sector script)
-- Turns a post shader on while the player is in the sector, and off when they
-- leave.
--
-- Attach to: a sector.
--
-- Shows: a public Shader field, Renderer.AddPostShader and
-- Renderer.RemovePostShader.

public Shader shader = nil

local player
local isOn = false

function Start()
    player = Game.FindEntity("Player")
end

function Update()
    if player == nil or shader == nil then return end

    local inside = sector:ContainsEntity(player)
    if inside == isOn then return end
    isOn = inside

    if inside then Renderer.AddPostShader(shader) else Renderer.RemovePostShader(shader) end
end

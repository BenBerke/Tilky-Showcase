-- LevelVertexShader.lua
-- Turns a vertex shader on for this level only. To use one in the whole game,
-- pick it in Project Settings > Default Assets instead, with no script.
--
-- Attach to: any entity.
--
-- Shows: Renderer.SetVertexShader.

public Shader shader = nil

function Start()
    -- What a script turns on ends with the level, so nothing has to undo this.
    Renderer.SetVertexShader(shader)
end

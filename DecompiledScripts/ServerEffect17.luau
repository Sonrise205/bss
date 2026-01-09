local v0 = 0;
local l_ParticleEmitter_0 = script.Parent["Snow Machine Model"].EmitterPart.ParticleEmitter;
local l_SnowEmitter_0 = script.Parent["Snow Machine Model"].EmitterPart.SnowEmitter;
return function(v3) --[[ Line: 6 ]]
    -- upvalues: l_ParticleEmitter_0 (copy), l_SnowEmitter_0 (copy), v0 (ref)
    local l_Name_0 = v3.Name;
    require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(30, nil, "\226\157\132\239\184\143 " .. l_Name_0 .. " activated the Snow Machine! \226\157\132\239\184\143");
    l_ParticleEmitter_0.Enabled = true;
    l_SnowEmitter_0.Enabled = true;
    v0 = tick() + 28;
    spawn(function() --[[ Line: 18 ]]
        -- upvalues: l_ParticleEmitter_0 (ref), l_SnowEmitter_0 (ref)
        wait(28);
        if tick() >= 27 then
            l_ParticleEmitter_0.Enabled = false;
            l_SnowEmitter_0.Enabled = false;
        end;
    end);
end;
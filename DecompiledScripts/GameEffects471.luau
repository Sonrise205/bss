local v0 = {};
local v1 = {};
for _, v3 in ipairs(script:GetChildren()) do
    require(v3).Name = v3.Name;
    v1[v3.Name] = v1;
end;
v0.Run = function(v4) --[[ Line: 53 ]] --[[ Name: Run ]]
    return require(game.ServerStorage.GameEffectsServer).Run(v4);
end;
v0.PlayerRun = function(v5, v6) --[[ Line: 75 ]] --[[ Name: PlayerRun ]]
    -- upvalues: v0 (copy)
    local v7 = {};
    for v8, v9 in pairs(v6) do
        v7[v8] = v9;
    end;
    v7.Player = v5;
    v0.Run(v7);
end;
return v0;
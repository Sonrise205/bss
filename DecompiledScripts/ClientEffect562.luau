local l_Parent_0 = script.Parent;
return function() --[[ Line: 6 ]]
    -- upvalues: l_Parent_0 (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    require(game.ReplicatedStorage.StatTools).SetFlag(v1, "CutVines");
    script.Parent.Platform.SoundCut:Play();
    local l_Vines_0 = l_Parent_0.Vines;
    l_Vines_0.Inviswall:Destroy();
    spawn(function() --[[ Line: 20 ]]
        -- upvalues: l_Vines_0 (copy)
        local v3 = require(game.ReplicatedStorage.Shuffle)(l_Vines_0:GetChildren());
        for _, v5 in ipairs(v3) do
            local v6 = v5:Clone();
            v6.Anchored = false;
            v6.Parent = workspace.Camera;
            v5:Destroy();
            wait(0.2);
        end;
    end);
end;
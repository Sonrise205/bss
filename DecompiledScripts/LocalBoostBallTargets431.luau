local v0 = {};
local v1 = nil;
v0.Init = function() --[[ Line: 5 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref)
    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v3 = require(game.ReplicatedStorage.StatTools);
    v1 = {};
    local l_Children_0 = workspace.TheGamesEvent.Targets:GetChildren();
    for _, v6 in ipairs(l_Children_0) do
        if v6.Name == "Target" then
            local l_Value_0 = v6.TargetID.Value;
            v1[l_Value_0] = v6;
            local v8 = v3.GetTotal(v2, {
                "BoostBalls", 
                "TargetHits", 
                (tostring(l_Value_0))
            });
            if v8 and v8 > 0 then
                v6.Target.Color = Color3.fromRGB(65, 188, 51);
                if v6:FindFirstChild("TargetVisual") then
                    v6.TargetVisual.Color = Color3.fromRGB(65, 188, 51);
                end;
            end;
        end;
    end;
    require(game.ReplicatedStorage.Events).ClientListen("GolfTargetHit", function(v9) --[[ Line: 45 ]]
        -- upvalues: v1 (ref)
        if not v1 then
            return;
        else
            local v10 = v1[v9];
            if not v10 then
                return;
            else
                v10.Target.Color = Color3.fromRGB(65, 188, 51);
                if v10:FindFirstChild("TargetVisual") then
                    v10.TargetVisual.Color = Color3.fromRGB(65, 188, 51);
                end;
                return;
            end;
        end;
    end);
end;
return v0;
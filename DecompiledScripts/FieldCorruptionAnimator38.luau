local v0 = {};
local v1 = require(game.ReplicatedStorage.GlitchFX);
local v2 = 0;
local v3 = {};
v0.Init = function() --[[ Line: 21 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("FieldCorruptionSet", function(v4, v5) --[[ Line: 25 ]]
        -- upvalues: v0 (ref)
        v0.SetCorruption(v4, v5);
    end);
    task.spawn(function() --[[ Line: 30 ]]
        -- upvalues: v0 (ref)
        while true do
            wait(0.5);
            v0.Update();
        end;
    end);
end;
v0.SetCorruption = function(v6, v7) --[[ Line: 39 ]] --[[ Name: SetCorruption ]]
    -- upvalues: v3 (ref), v2 (ref), v1 (copy)
    local v8 = v3[v6];
    if not v8 then
        if v7 <= 0 then
            return;
        else
            v8 = {
                Amount = 0, 
                NextFXTime = time() + 1 + math.random() * 2
            };
            local v9 = require(game.ReplicatedStorage.LocalFlowerTools).GetZone(v6);
            if not v9 then
                return;
            else
                local v10 = v9.SourceRect:Clone();
                v10.Size = Vector3.new(v10.Size.X, 26, v10.Size.Z);
                v10.Position = Vector3.new(v10.Position.X, v10.Position.Y + 13, v10.Position.Z);
                v8.GlitchRect = v10;
                v3[v6] = v8;
                v2 = v2 + 1;
            end;
        end;
    end;
    if v8.Amount == v7 then
        return;
    else
        if v8.Amount < v7 then
            v1.AuraAroundZonePart(v8.GlitchRect, 1, 2, nil, 10);
        end;
        v8.Amount = v7;
        if v7 <= 0 then
            v3[v6] = nil;
            v2 = v2 - 1;
        end;
        return;
    end;
end;
v0.UpdateZone = function(v11, v12) --[[ Line: 109 ]] --[[ Name: UpdateZone ]]
    -- upvalues: v1 (copy)
    if v12 < v11.NextFXTime then
        return;
    else
        local v13 = math.clamp(v11.Amount * 0.001, 0, 1);
        local v14 = math.floor(v13 * 3 + 10 + 0.5);
        v1.AuraAroundZonePart(v11.GlitchRect, 1, 2, nil, v14);
        v11.NextFXTime = v12 + (v13 * -2.5 + 4 - 0.5 + math.random());
        return;
    end;
end;
v0.Update = function() --[[ Line: 130 ]] --[[ Name: Update ]]
    -- upvalues: v2 (ref), v3 (ref), v0 (copy)
    if v2 <= 0 then
        return;
    else
        local v15 = time();
        local v16 = {};
        for v17, v18 in pairs(v3) do
            if v18.Amount > 0 then
                v0.UpdateZone(v18, v15);
                v16[v17] = v18;
            end;
        end;
        v3 = v16;
        return;
    end;
end;
return v0;
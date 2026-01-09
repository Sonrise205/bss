local v0 = {
    Initiated = false
};
local v1 = nil;
local v2 = nil;
local v3 = nil;
local v4 = require(game.ReplicatedStorage.OsTime);
v0.Init = function() --[[ Line: 25 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy), v1 (ref), v2 (ref), v3 (ref)
    if v0.Initiated then
        return;
    else
        v1 = {};
        v2 = {};
        v3 = {};
        local v5 = game.Workspace:WaitForChild("FlowerZones"):getChildren();
        local _ = game.Workspace:WaitForChild("Flowers");
        for _, v8 in ipairs(v5) do
            local l_ID_0 = v8:FindFirstChild("ID");
            if not l_ID_0 then
                error("no id ref for flower zone " .. v8.Name);
            end;
            local l_Value_0 = l_ID_0.Value;
            if v2[l_Value_0] ~= nil then
                error("flower zone id " .. l_Value_0 .. " assigned to multiple zones");
            end;
            local v11 = {
                ID = l_Value_0, 
                SourceRect = v8, 
                Name = v8.Name, 
                ShortName = v8.ShortName.Value
            };
            v2[l_Value_0] = v11;
            v3[v8.Name] = v11;
            table.insert(v1, v11);
        end;
        v0.Initiated = true;
        return;
    end;
end;
v0.FetchStamp = function(_, _, _, _, _) --[[ Line: 229 ]] --[[ Name: FetchStamp ]]

end;
local v17 = {};
v0.GetZone = function(v18) --[[ Line: 238 ]] --[[ Name: GetZone ]]
    -- upvalues: v3 (ref)
    if not v3 then
        return nil;
    else
        return v3[v18];
    end;
end;
v0.GetZones = function() --[[ Line: 245 ]] --[[ Name: GetZones ]]
    -- upvalues: v0 (copy), v3 (ref)
    if not v0.Initiated then
        v0.Init();
    end;
    return v3;
end;
v0.UpdateFieldBoostParticles = function() --[[ Line: 254 ]] --[[ Name: UpdateFieldBoostParticles ]]
    -- upvalues: v0 (copy), v1 (ref), v17 (ref), v4 (copy)
    v0.Init();
    local v19 = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile);
    local _ = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v21 = 1e999;
    local v22 = {};
    for _, v24 in ipairs(v1) do
        local v25 = v24.Name .. " Boost";
        local v26, v27 = v19.GetBuffInfo(v25);
        local v28 = v17[v24];
        if v26 then
            if not v28 then
                v28 = {
                    Particles = script.BoostSparkles:Clone(), 
                    StartTime = v26, 
                    Stacks = nil
                };
                v28.Particles.Parent = v24.SourceRect;
            end;
            v27 = v27 or 1;
            if v28.Stacks ~= v27 then
                v28.Stacks = v27;
                v28.Particles.Rate = 200 + 150 * (v28.Stacks - 1);
                local v29 = (v27 - 1) / 2;
                v28.Particles.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.2, 0.1), 
                    NumberSequenceKeypoint.new(1, 0.4 + 0.4 * v29, 0.2 + 0.4 * v29)
                });
            end;
            v28.Particles.Enabled = true;
            v28.StartTime = v26;
            v21 = math.min(v26, v21);
            v22[v24] = v28;
        elseif v28 then
            v28.Particles.Enabled = false;
        end;
    end;
    v17 = v22;
    if v21 < 1e999 then
        local _ = v21 + 900;
        local v31 = math.max(0, v21 - v4());
        do
            local l_v31_0 = v31;
            spawn(function() --[[ Line: 326 ]]
                -- upvalues: l_v31_0 (ref), v17 (ref), v22 (copy), v0 (ref)
                wait(l_v31_0);
                if v17 ~= v22 then
                    return;
                else
                    v0.UpdateFieldBoostParticles();
                    return;
                end;
            end);
        end;
    end;
end;
return v0;
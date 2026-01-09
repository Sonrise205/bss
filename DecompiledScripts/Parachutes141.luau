local v0 = {};
local v1 = {
    Parachute = {
        Speed = 30, 
        Float = -14, 
        Description = "A parachute you can use to glide down the mountain and reach new places! Press jump while in the air to open.", 
        Cost = 500000
    }, 
    Glider = {
        Speed = 70, 
        Float = -24, 
        Description = "Floats much faster than the Parachute, allowing you to fly through the sky!  Press jump while in the air to open.", 
        Cost = 5000000
    }, 
    DebugGlider = {
        Speed = 70, 
        Float = 30, 
        Description = "Flies upward.", 
        Cost = 999999999999999
    }
};
(function() --[[ Line: 42 ]] --[[ Name: init ]]
    -- upvalues: v1 (copy)
    local l_ParachuteModels_0 = game:GetService("ReplicatedStorage"):WaitForChild("ParachuteModels");
    for v3, v4 in pairs(v1) do
        v4.Model = l_ParachuteModels_0[v3]:Clone();
    end;
end)();
v0.Get = function(v5) --[[ Line: 57 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v5];
end;
v0.GetStat = function(v6, v7) --[[ Line: 61 ]] --[[ Name: GetStat ]]
    -- upvalues: v1 (copy)
    local v8 = v1[v6];
    if not v8 then
        return nil;
    else
        return v8[v7];
    end;
end;
v0.Exists = function(v9) --[[ Line: 67 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    return v1[v9] ~= nil;
end;
v0.Make = function(v10) --[[ Line: 73 ]] --[[ Name: Make ]]
    -- upvalues: v0 (copy)
    local v11 = v0.GetStat(v10, "Model");
    if not v11 then
        return nil;
    else
        return v11:Clone();
    end;
end;
v0.SyncStats = function(v12) --[[ Line: 80 ]] --[[ Name: SyncStats ]]
    -- upvalues: v0 (copy)
    local l_Parachutes_0 = v12.Parachutes;
    if not l_Parachutes_0 then
        l_Parachutes_0 = {};
    else
        local v14 = {};
        for _, v16 in ipairs(l_Parachutes_0) do
            if v0.Exists(v16) then
                table.insert(v14, v16);
            end;
        end;
        l_Parachutes_0 = v14;
    end;
    v12.Parachutes = l_Parachutes_0;
    local l_EquippedParachute_0 = v12.EquippedParachute;
    if l_EquippedParachute_0 == nil or not v0.Exists(l_EquippedParachute_0) then
        v12.EquippedParachute = "None";
    end;
end;
v0.SpawnLocalController = function() --[[ Line: 105 ]] --[[ Name: SpawnLocalController ]]

end;
return v0;
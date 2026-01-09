local v0 = {};
local v1 = {
    None = {
        Description = "No container.", 
        Cost = 0, 
        Capacity = 0
    }, 
    Pouch = {
        Description = "A small bag. Holds up to 200 pollen.", 
        Cost = 0, 
        Capacity = 200
    }, 
    Jar = {
        Description = "A durable plastic jar. Holds up to 750 pollen.", 
        Cost = 650, 
        Capacity = 750
    }, 
    Backpack = {
        Description = "A heavy-duty backpack. Holds up to 3,500 pollen.", 
        Cost = 5500, 
        Capacity = 3500
    }, 
    Canister = {
        Description = "A high-tech container. Holds up to 10,000 pollen.", 
        Cost = 22000, 
        Capacity = 10000
    }, 
    ["Mega-Jug"] = {
        Description = "A humongous jug! Holds up to 24,000 pollen.", 
        Cost = 50000, 
        Capacity = 24000
    }, 
    Compressor = {
        Description = "A machine which packs pollen down to increase storage capacity to 50,000.", 
        Cost = 160000, 
        Capacity = 50000
    }, 
    ["Elite Barrel"] = {
        Description = "The worlds most advanced barrel. Holds up to 100,000 pollen.", 
        Cost = 650000, 
        Capacity = 100000
    }, 
    ["Port-O-Hive"] = {
        Description = "A miniature hive you can wear on your back! Can store up to 150,000 pollen.", 
        Cost = 1250000, 
        Capacity = 150000
    }, 
    ["Porcelain Port-O-Hive"] = {
        Description = "The rarest and most precious Port-O-Hive in the world. Can store up to 500,000 pollen.", 
        Cost = 250000000, 
        Capacity = 500000
    }, 
    ["Debug-Bag"] = {
        Description = "A miniature hive you can wear on your back! Can store up to 150,000 pollen.", 
        Cost = 1e999, 
        Capacity = 500000
    }
};
(function() --[[ Line: 75 ]] --[[ Name: init ]]
    -- upvalues: v1 (copy)
    local l_BackpackModels_0 = game:GetService("ReplicatedStorage"):WaitForChild("BackpackModels");
    local l_UpdateMeter_0 = script:WaitForChild("UpdateMeter");
    for v4, v5 in pairs(v1) do
        local l_l_BackpackModels_0_FirstChild_0 = l_BackpackModels_0:FindFirstChild(v4);
        l_UpdateMeter_0:Clone().Parent = l_l_BackpackModels_0_FirstChild_0;
        local l_BoolValue_0 = Instance.new("BoolValue");
        l_BoolValue_0.Name = "NoMorph";
        l_BoolValue_0.Value = true;
        l_BoolValue_0.Parent = l_l_BackpackModels_0_FirstChild_0;
        v5.Model = l_l_BackpackModels_0_FirstChild_0;
    end;
end)();
v0.GetStat = function(v8, v9) --[[ Line: 109 ]] --[[ Name: GetStat ]]
    -- upvalues: v1 (copy)
    local v10 = v1[v8];
    if not v10 then
        return nil;
    else
        return v10[v9];
    end;
end;
v0.Exists = function(v11) --[[ Line: 115 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    return v1[v11] ~= nil;
end;
v0.Make = function(v12) --[[ Line: 121 ]] --[[ Name: Make ]]
    -- upvalues: v0 (copy)
    local v13 = v0.GetStat(v12, "Model");
    if not v13 then
        return nil;
    else
        return v13:Clone();
    end;
end;
v0.SyncStats = function(v14) --[[ Line: 128 ]] --[[ Name: SyncStats ]]
    -- upvalues: v0 (copy)
    local l_Backpacks_0 = v14.Backpacks;
    if not l_Backpacks_0 then
        l_Backpacks_0 = {
            "Pouch"
        };
    else
        local v16 = {};
        for _, v18 in ipairs(l_Backpacks_0) do
            if v0.Exists(v18) then
                table.insert(v16, v18);
            end;
        end;
        l_Backpacks_0 = v16;
    end;
    v14.Backpacks = l_Backpacks_0;
    if v14.EquippedBackpack == nil or not v0.Exists(v14.EquippedBackpack) then
        v14.EquippedBackpack = "Pouch";
    end;
end;
return v0;
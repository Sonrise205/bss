local v0 = {};
local v1 = {};
v0.Types = v1;
local v2 = {};
v0.TypeByID = v2;
v1.Soft = {
    ID = 1, 
    Upgrades = 1, 
    SuccessRate = 1
};
v1.Hard = {
    ID = 2, 
    Upgrades = 2, 
    SuccessRate = 0.6
};
v1.Caustic = {
    ID = 3, 
    Upgrades = 4, 
    SuccessRate = 0.25, 
    DestroyOnFail = true
};
v1.Swirled = {
    ID = 4, 
    Upgrade = 0, 
    SuccessRate = 1, 
    RerollStats = true
};
v1.Debug = {
    ID = 5, 
    Upgrades = 4, 
    SuccessRate = 1
};
for v3, v4 in pairs(v1) do
    v4.Name = v3;
    v2[v4.ID] = v4;
    v4.Icon = game.ReplicatedStorage.EggTypes:FindFirstChild(v3 .. "WaxIcon").Texture;
end;
v0.Get = function(v5) --[[ Line: 65 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v5];
end;
v0.GetType = function(v6) --[[ Line: 69 ]] --[[ Name: GetType ]]
    -- upvalues: v1 (copy)
    return v1[v6];
end;
v0.ByID = function(v7) --[[ Line: 73 ]] --[[ Name: ByID ]]
    -- upvalues: v2 (copy)
    return v2[v7];
end;
return v0;
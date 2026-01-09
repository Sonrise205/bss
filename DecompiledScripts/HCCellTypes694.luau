local v0 = {};
local v1 = require(game.ReplicatedStorage.BeeTypes);
local v2 = v1.GetRarityColors();
local v3 = {
    Color = Color3.fromRGB(25, 25, 25), 
    Transparency = 0, 
    BeeType = nil
};
local v4 = {};
local v5 = {};
local function _(v6, v7) --[[ Line: 24 ]] --[[ Name: addType ]]
    -- upvalues: v5 (copy), v3 (copy), v4 (copy)
    local v8 = #v5 + 1;
    v7.ID = v8;
    v7.Name = v6;
    for v9, v10 in pairs(v3) do
        if not v7[v9] then
            v7[v9] = v10;
        end;
    end;
    v4[v6] = v7;
    v5[v8] = v7;
end;
local v12 = {};
local function _(v13, v14) --[[ Line: 46 ]] --[[ Name: addToRarityPool ]]
    -- upvalues: v12 (copy)
    if v12[v13] == nil then
        v12[v13] = {};
    end;
    table.insert(v12[v13], v14);
end;
local v16 = {
    Color = Color3.fromRGB(135, 114, 28), 
    Transparency = 0
};
local v17 = #v5 + 1;
v16.ID = v17;
v16.Name = "Empty";
for v18, v19 in pairs(v3) do
    if not v16[v18] then
        v16[v18] = v19;
    end;
end;
v4.Empty = v16;
v5[v17] = v16;
v16 = v1:GetAllTypes();
for v20, v21 in pairs(v16) do
    local v22 = v20 .. "Bee";
    local l_Rarity_0 = v21.Rarity;
    if not v21.Hidden then
        if v12[l_Rarity_0] == nil then
            v12[l_Rarity_0] = {};
        end;
        table.insert(v12[l_Rarity_0], v22);
    end;
    local v24 = {
        Rarity = l_Rarity_0, 
        Color = v2[l_Rarity_0], 
        BeeType = v20
    };
    local v25 = v1:Get(v20);
    if not v25 then
        print("there is no btdef for beetype " .. v21);
    end;
    if v25.Unique then
        v24.Unique = true;
    end;
    local v26 = #v5 + 1;
    v24.ID = v26;
    v24.Name = v22;
    for v27, v28 in pairs(v3) do
        if not v24[v27] then
            v24[v27] = v28;
        end;
    end;
    v4[v22] = v24;
    v5[v26] = v24;
end;
v0.GetRarityColors = function() --[[ Line: 105 ]] --[[ Name: GetRarityColors ]]
    -- upvalues: v2 (copy)
    return v2;
end;
v0.GetType = function(_, v30) --[[ Line: 108 ]] --[[ Name: GetType ]]
    -- upvalues: v4 (copy)
    return v4[v30];
end;
v0.GetByID = function(_, v32) --[[ Line: 109 ]] --[[ Name: GetByID ]]
    -- upvalues: v5 (copy)
    return v5[v32];
end;
v0.NameToID = function(_, v34) --[[ Line: 111 ]] --[[ Name: NameToID ]]
    -- upvalues: v4 (copy)
    local v35 = v4[v34];
    if v35 == nil then
        return nil;
    else
        return v35.ID;
    end;
end;
v0.IDToName = function(_, v37) --[[ Line: 117 ]] --[[ Name: IDToName ]]
    -- upvalues: v5 (copy)
    local v38 = v5[v37];
    if v38 == nil then
        return nil;
    else
        return v38.Name;
    end;
end;
v0.GetByBeeType = function(_, v40) --[[ Line: 123 ]] --[[ Name: GetByBeeType ]]
    return v40 .. "Bee";
end;
v0.GetColor = function(_, v42) --[[ Line: 129 ]] --[[ Name: GetColor ]]
    -- upvalues: v4 (copy)
    return v4[v42].Color;
end;
v0.GetBeeType = function(_, v44) --[[ Line: 130 ]] --[[ Name: GetBeeType ]]
    -- upvalues: v4 (copy)
    if not v4[v44] then
        print("NO CELL TYPE: " .. v44);
    end;
    return v4[v44].BeeType;
end;
v0.GetTransparency = function(_, v46) --[[ Line: 135 ]] --[[ Name: GetTransparency ]]
    -- upvalues: v4 (copy)
    return v4[v46].Transparency;
end;
v0.GetRarityPool = function(_, v48) --[[ Line: 137 ]] --[[ Name: GetRarityPool ]]
    -- upvalues: v12 (copy)
    local v49 = v12[v48];
    if v49 == nil then
        v49 = {};
    end;
    return v49;
end;
return v0;
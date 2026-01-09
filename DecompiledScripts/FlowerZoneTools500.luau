local v0 = {};
local v1 = {};
local v2 = {};
local l_Children_0 = game.Workspace:WaitForChild("FlowerZones"):GetChildren();
for _, v5 in ipairs(l_Children_0) do
    local v6 = {};
    local l_ID_0 = v5:FindFirstChild("ID");
    if not l_ID_0 then
        error("no id ref for flower zone " .. tostring(v5.Name));
    end;
    v6.Name = v5.Name;
    v6.ID = l_ID_0.Value;
    v1[v6.Name] = v6;
    v2[v6.ID] = v6;
end;
v0.GetZone = function(v8) --[[ Line: 34 ]] --[[ Name: GetZone ]]
    -- upvalues: v1 (copy)
    return v1[v8];
end;
v0.GetByID = function(v9) --[[ Line: 38 ]] --[[ Name: GetByID ]]
    -- upvalues: v2 (copy)
    return v2[v9];
end;
v0.GetZones = function() --[[ Line: 42 ]] --[[ Name: GetZones ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.GetZonesByIDs = function() --[[ Line: 46 ]] --[[ Name: GetZonesByIDs ]]
    -- upvalues: v2 (copy)
    return v2;
end;
v0.ZoneNameToID = function(v10) --[[ Line: 51 ]] --[[ Name: ZoneNameToID ]]
    -- upvalues: v1 (copy)
    local v11 = v1[v10];
    if not v11 then
        error("trying to get id for inexistant zone " .. tostring(v10));
    end;
    return v11.ID;
end;
v0.ZoneIDToName = function(v12) --[[ Line: 57 ]] --[[ Name: ZoneIDToName ]]
    -- upvalues: v2 (copy)
    local v13 = v2[v12];
    if not v13 then
        error("trying to get name for inexistant zone id " .. tostring(v12));
    end;
    return v13.Name;
end;
return v0;
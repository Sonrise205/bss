local v0 = {};
local v1 = {
    ["Bee Swarm Simulator Club"] = {
        ID = 3982592
    }
};
for _, v3 in pairs(v1) do
    v3.Name = v3;
end;
v0.Validate = function(v4, v5) --[[ Line: 18 ]] --[[ Name: Validate ]]
    -- upvalues: v1 (copy)
    local v6 = false;
    local v7 = false;
    local l_status_0, _ = pcall(function() --[[ Line: 25 ]]
        -- upvalues: v5 (ref), v4 (copy), v7 (ref), v1 (ref), v6 (ref)
        if not v5 then
            v5 = require(game.ServerStorage.PlayerStatManager).GetStats(v4);
            if not v5 then
                v7 = true;
                return;
            end;
        end;
        local v8 = v5.Groups or {};
        local v9 = {};
        for _, v11 in pairs(v1) do
            local v12 = false;
            for _, v14 in ipairs(v8) do
                if v14 == v11.ID then
                    v12 = true;
                    break;
                end;
            end;
            local v15 = v4:IsInGroup(v11.ID);
            if v15 then
                table.insert(v9, v11.ID);
            end;
            v6 = v6 or v12 ~= v15;
        end;
        v5.Groups = v9;
        require(game.ServerStorage.PlayerTools).CacheResetStat(v4, "Groups");
    end);
    if v7 then
        return false;
    elseif not l_status_0 then
        return false, v5;
    else
        return v6, v5;
    end;
end;
v0.Get = function(v18) --[[ Line: 78 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v18];
end;
v0.PlayerIsIn = function(v19, v20) --[[ Line: 82 ]] --[[ Name: PlayerIsIn ]]
    -- upvalues: v0 (copy)
    local v21 = v0.Get(v19);
    if not v21 then
        return false;
    else
        local l_Groups_0 = v20.Groups;
        if not l_Groups_0 then
            l_Groups_0 = {};
            v20.Groups = l_Groups_0;
        end;
        for _, v24 in ipairs(l_Groups_0) do
            if v24 == v21.ID then
                return true;
            end;
        end;
        return false;
    end;
end;
v0.ValidateAllPlayers = function() --[[ Line: 101 ]] --[[ Name: ValidateAllPlayers ]]
    -- upvalues: v0 (copy)
    local l_Players_0 = game:GetService("Players"):GetPlayers();
    for _, v27 in ipairs(l_Players_0) do
        local v28, v29 = v0.Validate(v27);
        if v28 then
            require(game.ServerStorage.PlayerTools).CacheReset(v27, v29);
        end;
    end;
end;
return v0;
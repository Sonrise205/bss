local v0 = {};
local v1 = require(game.ReplicatedStorage.RobuxDeals);
local v2 = {};
for v3, v4 in pairs(v1) do
    if v4.PassID ~= nil then
        v2[v3] = v4;
    end;
end;
v0.GetPasses = function() --[[ Line: 17 ]] --[[ Name: GetPasses ]]
    -- upvalues: v2 (copy)
    return v2;
end;
v0.Get = function(v5) --[[ Line: 19 ]] --[[ Name: Get ]]
    -- upvalues: v2 (copy)
    return v2[v5];
end;
v0.GetByID = function(v6) --[[ Line: 22 ]] --[[ Name: GetByID ]]
    -- upvalues: v2 (copy)
    for _, v8 in pairs(v2) do
        if v8.PassID == v6 then
            return v8;
        end;
    end;
    return nil;
end;
v0.ApplyEffect = function(v9, v10, v11) --[[ Line: 31 ]] --[[ Name: ApplyEffect ]]
    -- upvalues: v2 (copy)
    local v12 = v2[v10];
    if not v12 then
        return;
    else
        local v13 = require(game.ServerStorage.PlayerStatManager);
        if not v11 then
            v11 = v13.GetStats(v9);
        end;
        if not v11 then
            return;
        else
            local v14 = require(game.ReplicatedStorage.ItemPackages);
            local l_Items_0 = v12.Items;
            for _, v17 in ipairs(l_Items_0) do
                local v18 = {};
                for v19, v20 in pairs(v17) do
                    v18[v19] = v20;
                end;
                if v14.CanGive(v18, v11, v9) then
                    v14.Give(v18, v11, v9);
                end;
            end;
            return;
        end;
    end;
end;
v0.ValidateGamePasses = function(v21, v22) --[[ Line: 69 ]] --[[ Name: ValidateGamePasses ]]
    -- upvalues: v2 (copy), v0 (copy)
    local l_MarketplaceService_0 = game:GetService("MarketplaceService");
    if not v22.RobuxPurchases then
        v22.RobuxPurchases = {};
    end;
    local l_ServerType_0 = game.Workspace:FindFirstChild("ServerType");
    if l_ServerType_0 then
        local v25 = false;
        if l_ServerType_0.Value ~= "Release" then
            v25 = game.PlaceId ~= 1537690962;
        end;
        l_ServerType_0 = v25;
    else
        l_ServerType_0 = false;
    end;
    for v26, v27 in pairs(v2) do
        local v28 = false;
        do
            local l_v28_0 = v28;
            local l_status_0, _ = pcall(function() --[[ Line: 89 ]]
                -- upvalues: l_v28_0 (ref), l_MarketplaceService_0 (copy), v21 (copy), v27 (copy)
                l_v28_0 = l_MarketplaceService_0:UserOwnsGamePassAsync(v21.UserId, v27.PassID);
            end);
            if l_ServerType_0 or l_status_0 and l_v28_0 then
                v22.RobuxPurchases[v26] = 1;
                v0.ApplyEffect(v21, v26, v22);
            else
                v22.RobuxPurchases[v26] = nil;
            end;
        end;
    end;
end;
return v0;
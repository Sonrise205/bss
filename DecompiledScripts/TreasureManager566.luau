local v0 = {};
local v1 = true;
if workspace.ServerType ~= "Release" then
    v1 = require(game.ReplicatedFirst.PlaceInfo).IsReleaseGame;
end;
v0.StoreID = function(v2, v3) --[[ Line: 9 ]] --[[ Name: StoreID ]]
    local v4 = require(game.ServerStorage.PlayerStatManager);
    local v5 = v4.GetStat(v2, "Treasures");
    if not v5 then
        v5 = {};
        v4:SetStat(v2, "Treasures", v5);
    end;
    for _, v7 in ipairs(v5) do
        if v7 == v3 then
            return false;
        end;
    end;
    table.insert(v5, v3);
    return true;
end;
v0.ServerInit = function() --[[ Line: 35 ]] --[[ Name: ServerInit ]]
    -- upvalues: v1 (copy)
    local v8 = require(game.ReplicatedStorage.Collectibles);
    local l_Treasures_0 = game.Workspace:WaitForChild("Treasures");
    local l_l_Treasures_0_Children_0 = l_Treasures_0:GetChildren();
    for _, v12 in ipairs(l_l_Treasures_0_Children_0) do
        if not v1 or not v12:FindFirstChild("DebugSafeguard") then
            local v13 = 1;
            if v12:FindFirstChild("ItemAmount") then
                v13 = v12.ItemAmount.Value;
            end;
            local v14 = {
                Category = v12.ItemCategory.Value, 
                Type = v12.ItemType.Value, 
                Amount = v13, 
                TreasureID = v12.Name
            };
            if v12:FindFirstChild("IgnoreCap") and v12.IgnoreCap.Value then
                v14.IgnoreCap = true;
            end;
            local l_CollectMsg_0 = v12:FindFirstChild("CollectMsg");
            if l_CollectMsg_0 then
                v14.GiveMsg = l_CollectMsg_0.Value;
            end;
            local v16 = {
                Pos = v12.Position + Vector3.new(0, 2, 0, 0), 
                Permanent = true, 
                RespawnDelay = 4, 
                Sparkles = true, 
                IsTreasure = true, 
                Sound = script.CollectSound, 
                Color = script.CoinColor.Value, 
                Item = v14
            };
            v8.Make(v16);
            v12.Transparency = 1;
        end;
    end;
    l_Treasures_0:Destroy();
end;
return v0;
local v0 = {};
local v1 = require(game.ReplicatedStorage.BundleTypes);
local v2 = require(game.ReplicatedStorage.Events);
v0.Exists = function(v3) --[[ Line: 25 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    if not v3.Type then
        return true;
    else
        return v1.Get(v3.Type) ~= nil;
    end;
end;
v0.PlayerHas = function(_, _) --[[ Line: 31 ]] --[[ Name: PlayerHas ]]
    return false;
end;
v0.Title = function(v6, v7, v8) --[[ Line: 39 ]] --[[ Name: Title ]]
    -- upvalues: v1 (copy)
    local v9 = v1.Get(v6.Type);
    if not v9 then
        return nil;
    else
        local l_DisplayName_0 = v9.DisplayName;
        if type(l_DisplayName_0) == "function" then
            l_DisplayName_0 = l_DisplayName_0(v7, v8);
        end;
        return l_DisplayName_0;
    end;
end;
v0.Description = function(v11, v12, v13) --[[ Line: 54 ]] --[[ Name: Description ]]
    -- upvalues: v1 (copy)
    local v14 = v1.Get(v11.Type);
    if not v14 then
        return nil;
    else
        return v14:GetDescription(v12, v13);
    end;
end;
v0.GetCost = function(v15, v16, v17) --[[ Line: 61 ]] --[[ Name: GetCost ]]
    -- upvalues: v1 (copy)
    local v18 = v1.Get(v15.Type);
    if not v18 then
        return nil;
    elseif require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    else
        return (v18:MakeCost(v16, false, v17, v15.Amount));
    end;
end;
v0.CanGive = function(v19, v20, v21) --[[ Line: 113 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v19, v20, v21) then
        return false;
    else
        local v22 = v1.Get(v19.Type);
        if v22:PlayerStatsLimitExceeded(v20, v21) then
            return false;
        else
            local v23 = require(game.ReplicatedStorage.OsTime)();
            local l_v22_Expiration_0 = v22:GetExpiration();
            if l_v22_Expiration_0 and (v23 == 0 or l_v22_Expiration_0 <= v23) then
                return false;
            else
                local v25 = v22:MakePacks(v20, true, v21);
                if not v25 then
                    print("cant give cause no packs");
                    return false;
                else
                    local v26 = require(game.ReplicatedStorage.ItemPackages);
                    for _, v28 in ipairs(v25) do
                        if not v26.CanGive(v28, v20, v21) then
                            return false;
                        end;
                    end;
                    return true;
                end;
            end;
        end;
    end;
end;
v0.CanPurchase = function(v29, v30, v31) --[[ Line: 160 ]] --[[ Name: CanPurchase ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v29, v30, v31) then
        return false;
    else
        local v32 = v1.Get(v29.Type);
        if v32:PlayerStatsLimitExceeded(v30, v31) then
            return false;
        else
            local v33 = require(game.ReplicatedStorage.OsTime)();
            local l_v32_Expiration_0 = v32:GetExpiration();
            if l_v32_Expiration_0 and (v33 == 0 or l_v32_Expiration_0 <= v33) then
                return false;
            elseif not v0.CheckRequirements(v29, v30, v31) then
                return false;
            else
                local v35 = v32:MakePacks(v30, true, v31);
                if not v35 then
                    return false;
                else
                    local v36 = require(game.ReplicatedStorage.ItemPackages);
                    if v32.ForwardCapacity then
                        for _, v38 in ipairs(v35) do
                            local v39, v40 = v36.CanPurchase(v38, v30, v31);
                            if not v39 then
                                return v39, v40;
                            end;
                        end;
                    end;
                    for _, v42 in ipairs(v35) do
                        local v43, v44 = v36.CanGive(v42, v30, v31);
                        if not v43 then
                            return false, v44;
                        end;
                    end;
                    return true;
                end;
            end;
        end;
    end;
end;
v0.Give = function(v45, v46, v47) --[[ Line: 212 ]] --[[ Name: Give ]]
    -- upvalues: v1 (copy), v2 (copy)
    local v48 = v1.Get(v45.Type);
    if not v48 then
        return false;
    else
        if v47 then
            local v49 = require(game.ServerStorage.PlayerTools);
            if v47 and v48.AlertOnPurchase and v48.DisplayName then
                v49.Alert(v47, "Purchased " .. v48.DisplayName .. "!", "Gold");
            end;
            local v50 = require(game.ReplicatedStorage.ItemPackages);
            local v51 = v48:MakePacks(v46, false, v47);
            for _, v53 in ipairs(v51) do
                v53.Mute = v45.Mute;
                v50.Give(v53, v46, v47);
            end;
            if not v45.Mute then
                v2.ServerCall("ServerItemPackEvent", v47, "Give", v45);
            end;
        end;
        return true;
    end;
end;
v0.Take = function(_, _, _) --[[ Line: 263 ]] --[[ Name: Take ]]
    return false;
end;
v0.Equippable = function(_, _, _) --[[ Line: 272 ]] --[[ Name: Equippable ]]
    return false;
end;
v0.PlayerHasEquipped = function(_, _) --[[ Line: 281 ]] --[[ Name: PlayerHasEquipped ]]
    return false;
end;
v0.PurchaseEffect = function(v62, v63, v64) --[[ Line: 289 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v1 (copy)
    local v65 = v1.Get(v62.Type);
    if not v65 then
        return false;
    else
        local v66 = v65:MakePacks(v63, false, v64);
        local v67 = require(game.ReplicatedStorage.ItemPackages);
        for _, v69 in ipairs(v66) do
            v69.Mute = v62.Mute;
            v67.PurchaseEffect(v69, v63, v64);
        end;
        v65:PlayerStatsIncrement(v63, v64);
        if v64 then
            require(game.ServerStorage.PlayerTools).CacheResetStat(v64, {
                "Totals", 
                "Bundles"
            }, {
                UpdateQuestMenu = true, 
                UpdateBeequipsMenu = true, 
                UpdatesBeequips = true
            });
            return;
        else
            return;
        end;
    end;
end;
v0.Unequip = function(_, _, _) --[[ Line: 339 ]] --[[ Name: Unequip ]]
    return false;
end;
v0.Equip = function(_, _, _) --[[ Line: 345 ]] --[[ Name: Equip ]]
    return false;
end;
v0.Icon = function(v76) --[[ Line: 353 ]] --[[ Name: Icon ]]
    -- upvalues: v1 (copy)
    local v77 = v1.Get(v76.Type);
    if not v77 then
        return nil;
    else
        return v77.Icon;
    end;
end;
v0.PurchaseExpiration = function(v78, _, v80) --[[ Line: 364 ]] --[[ Name: PurchaseExpiration ]]
    -- upvalues: v1 (copy)
    local v81 = v1.Get(v78.Type);
    if not v81 then
        return nil;
    elseif v81.Expiration then
        return v81.Expiration, "Offer ends in:";
    elseif not v81.Generator then
        return nil;
    else
        local l_v81_Expiration_0, v83 = v81:GetExpiration(v80);
        return l_v81_Expiration_0, v83;
    end;
end;
v0.CheckRequirements = function(v84, v85, v86) --[[ Line: 391 ]] --[[ Name: CheckRequirements ]]
    -- upvalues: v0 (copy)
    local v87 = v0.PurchaseRequirements(v84, v85, v86);
    if not v87 then
        return true;
    else
        return require(game.ReplicatedStorage.StatTools).CheckReqs(v85, v87);
    end;
end;
v0.PurchaseRequirements = function(v88, _, v90) --[[ Line: 405 ]] --[[ Name: PurchaseRequirements ]]
    -- upvalues: v1 (copy)
    local v91 = v1.Get(v88.Type);
    if not v91 then
        return nil;
    else
        return (v91:GetPurchaseRequirements(v90));
    end;
end;
return v0;
local v0 = {};
local v1 = require(game.ReplicatedStorage.Collectors);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = require(game.ReplicatedStorage.AlertBoxes);
v0.Exists = function(v4) --[[ Line: 10 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    local l_Type_0 = v4.Type;
    if l_Type_0 == nil then
        return false;
    else
        return v1.Exists(l_Type_0);
    end;
end;
v0.PlayerHas = function(v6, v7) --[[ Line: 16 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy)
    if not v7 then
        return false;
    elseif not v0.Exists(v6) then
        return false;
    else
        local l_Collectors_0 = v7.Collectors;
        if l_Collectors_0 == nil then
            return false;
        else
            for _, v10 in ipairs(l_Collectors_0) do
                if v10 == v6.Type then
                    return true;
                end;
            end;
            return false;
        end;
    end;
end;
v0.Title = function(v11) --[[ Line: 27 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v11) then
        return nil;
    else
        return v11.Type;
    end;
end;
v0.Description = function(v12) --[[ Line: 32 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v12) then
        return nil;
    else
        return v1.GetStat(v12.Type, "Description");
    end;
end;
v0.CanGive = function(v13, v14) --[[ Line: 37 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v13) then
        return false;
    else
        return not v0.PlayerHas(v13, v14);
    end;
end;
v0.CheckRequirements = function(v15, v16) --[[ Line: 43 ]] --[[ Name: CheckRequirements ]]
    -- upvalues: v1 (copy)
    local l_Type_1 = v15.Type;
    local v18 = v1.Get(l_Type_1);
    if v18.Restricted then
        return false;
    elseif v18.Requirements and not require(game.ReplicatedStorage.StatTools).CheckReqs(v16, v18.Requirements) then
        return false;
    else
        return true;
    end;
end;
v0.GetCost = function(v19, _) --[[ Line: 71 ]] --[[ Name: GetCost ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v19) then
        return nil;
    elseif require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    else
        local v21 = v1.GetStat(v19.Type, "Cost");
        local v22 = v1.Get(v19.Type);
        local v23 = {
            Category = "Honey", 
            Amount = v21
        };
        if not v22.Ingredients then
            return v23;
        else
            local v24 = {
                v23
            };
            local v25 = v1.Get(v19.Type);
            for _, v27 in ipairs(v25.Ingredients) do
                table.insert(v24, {
                    Category = "Eggs", 
                    Type = v27[1], 
                    Amount = v27[2]
                });
            end;
            return v24;
        end;
    end;
end;
v0.Give = function(v28, v29, v30) --[[ Line: 150 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v2 (copy), v3 (copy)
    if not v29 then
        return false;
    elseif not v0.Exists(v28) then
        return false;
    elseif v0.PlayerHas(v28, v29) then
        return false;
    else
        table.insert(v29.Collectors, v28.Type);
        if not v28.Mute then
            if v30 then
                v2.ServerCall("ServerItemPackEvent", v30, "Give", v28);
            else
                v3:Push("Received " .. v28.Type);
            end;
        end;
        return true;
    end;
end;
v0.CanPurchase = function(v31, v32, v33) --[[ Line: 174 ]] --[[ Name: CanPurchase ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v31) then
        return false;
    elseif not v0.CheckRequirements(v31, v32, v33) then
        return false;
    else
        return true;
    end;
end;
v0.Take = function(v34, v35) --[[ Line: 188 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    if not v0.PlayerHas(v34, v35) then
        return false;
    else
        local l_Collectors_1 = v35.Collectors;
        for v37, v38 in ipairs(l_Collectors_1) do
            if v38 == v34.Type then
                table.remove(l_Collectors_1, v37);
                return true;
            end;
        end;
        return false;
    end;
end;
local function _(v39, v40) --[[ Line: 202 ]] --[[ Name: unequipModel ]]
    if v40 == nil then
        return true;
    else
        local l_Character_0 = v40.Character;
        if l_Character_0 == nil then
            return true;
        else
            local l_l_Character_0_FirstChild_0 = l_Character_0:FindFirstChild(v39, true);
            if l_l_Character_0_FirstChild_0 then
                l_l_Character_0_FirstChild_0:Destroy();
            end;
            return true;
        end;
    end;
end;
local function _(v44, v45) --[[ Line: 233 ]] --[[ Name: equipModel ]]
    -- upvalues: v1 (copy)
    if v45 ~= nil then
        local l_Character_1 = v45.Character;
        if l_Character_1 ~= nil then
            local l_l_Character_1_FirstChild_0 = l_Character_1:FindFirstChild(v44, true);
            if l_l_Character_1_FirstChild_0 then
                l_l_Character_1_FirstChild_0:Destroy();
            end;
        end;
    end;
    if v45 == nil then
        return true;
    else
        local l_Character_2 = v45.Character;
        if l_Character_2 == nil then
            return true;
        elseif l_Character_2:FindFirstChildOfClass("Humanoid") == nil then
            return true;
        else
            v1.Make(v44).Parent = l_Character_2;
            return true;
        end;
    end;
end;
v0.Equippable = function(v50) --[[ Line: 255 ]] --[[ Name: Equippable ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v50) then
        return false;
    else
        return true;
    end;
end;
v0.PlayerHasEquipped = function(v51, v52) --[[ Line: 262 ]] --[[ Name: PlayerHasEquipped ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v51) then
        return false;
    else
        return v51.Type == v52.EquippedCollector;
    end;
end;
v0.PurchaseEffect = function(v53, v54, v55) --[[ Line: 276 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy)
    return v0.Equip(v53, v54, v55);
end;
v0.Unequip = function(v56, v57, v58, _, v60) --[[ Line: 291 ]] --[[ Name: Unequip ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v57 then
        return false;
    elseif not v0.Exists(v56) then
        return false;
    else
        local l_Type_2 = v56.Type;
        if v57.EquippedCollector ~= l_Type_2 then
            return false;
        else
            v57.EquippedCollector = "None";
            local v62 = v1.Get(v56.Type);
            if v58 then
                if not v60 and v62.BuffsToRemoveOnUnequip then
                    local v63 = require(game.ServerStorage.PlayerTools);
                    for _, v65 in ipairs(v62.BuffsToRemoveOnUnequip) do
                        v63.RemoveBuff(v58, v65);
                    end;
                end;
            else
                if v62.OnClientUnequip then
                    v62.OnClientUnequip();
                end;
                require(game.ReplicatedStorage.Collectors.LocalCollect).StopAnim();
            end;
            if v58 ~= nil then
                local l_Character_3 = v58.Character;
                if l_Character_3 ~= nil then
                    local l_l_Character_3_FirstChild_0 = l_Character_3:FindFirstChild(l_Type_2, true);
                    if l_l_Character_3_FirstChild_0 then
                        l_l_Character_3_FirstChild_0:Destroy();
                    end;
                end;
            end;
            return true;
        end;
    end;
end;
v0.Equip = function(v68, v69, v70) --[[ Line: 336 ]] --[[ Name: Equip ]]
    -- upvalues: v0 (copy), v1 (copy), v2 (copy)
    if not v69 then
        return false;
    elseif not v0.Exists(v68) then
        return false;
    elseif not v0.PlayerHas(v68, v69) then
        return false;
    elseif not v0.CheckRequirements(v68, v69) then
        return false;
    else
        local l_Type_3 = v68.Type;
        local l_EquippedCollector_0 = v69.EquippedCollector;
        if l_EquippedCollector_0 ~= l_Type_3 and l_EquippedCollector_0 ~= "None" then
            v0.Unequip({
                Type = l_EquippedCollector_0
            }, v69, v70, l_Type_3);
        end;
        if v70 then
            if l_EquippedCollector_0 == l_Type_3 then
                if v70 ~= nil then
                    local l_Character_4 = v70.Character;
                    if l_Character_4 ~= nil then
                        local l_l_Character_4_FirstChild_0 = l_Character_4:FindFirstChild(l_Type_3, true);
                        if l_l_Character_4_FirstChild_0 then
                            l_l_Character_4_FirstChild_0:Destroy();
                        end;
                    end;
                end;
                if v70 ~= nil then
                    local l_Character_5 = v70.Character;
                    if l_Character_5 ~= nil and l_Character_5:FindFirstChildOfClass("Humanoid") ~= nil then
                        v1.Make(l_Type_3).Parent = l_Character_5;
                    end;
                end;
                return true;
            else
                local v76 = v1.Get(v68.Type);
                if v76.BuffsToRemoveOnEquip then
                    local v77 = require(game.ServerStorage.PlayerTools);
                    for _, v79 in ipairs(v76.BuffsToRemoveOnEquip) do
                        v77.RemoveBuff(v70, v79);
                    end;
                end;
                v69.EquippedCollector = l_Type_3;
                if v70 ~= nil then
                    local l_Character_6 = v70.Character;
                    if l_Character_6 ~= nil then
                        local l_l_Character_6_FirstChild_0 = l_Character_6:FindFirstChild(l_Type_3, true);
                        if l_l_Character_6_FirstChild_0 then
                            l_l_Character_6_FirstChild_0:Destroy();
                        end;
                    end;
                end;
                if v70 ~= nil then
                    local l_Character_7 = v70.Character;
                    if l_Character_7 ~= nil and l_Character_7:FindFirstChildOfClass("Humanoid") ~= nil then
                        v1.Make(l_Type_3).Parent = l_Character_7;
                    end;
                end;
                v2.ServerCall("ServerItemPackEvent", v70, "Equip", v68);
            end;
        else
            v69.EquippedCollector = l_Type_3;
            local v83 = v1.Get(l_Type_3);
            if v83.OnClientEquip then
                v83.OnClientEquip();
            end;
            require(game.ReplicatedStorage.Collectors.LocalCollect).PlayIdleAnim();
        end;
        return true;
    end;
end;
v0.PurchaseRequirements = function(v84, _) --[[ Line: 401 ]] --[[ Name: PurchaseRequirements ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v84) then
        return nil;
    else
        local l_Type_4 = v84.Type;
        return v1.Get(l_Type_4).Requirements;
    end;
end;
return v0;
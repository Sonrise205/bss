local v0 = {};
local v1 = require(game.ReplicatedStorage.Accessories);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = require(game.ReplicatedStorage.AlertBoxes);
local function _(v4) --[[ Line: 11 ]] --[[ Name: getSlots ]]
    local l_EquippedAccessories_0 = v4.EquippedAccessories;
    if not l_EquippedAccessories_0 then
        l_EquippedAccessories_0 = {};
        v4.EquippedAccessories = l_EquippedAccessories_0;
    end;
    return l_EquippedAccessories_0;
end;
local function _(v7) --[[ Line: 20 ]] --[[ Name: getOwned ]]
    local l_Accessories_0 = v7.Accessories;
    if not l_Accessories_0 then
        l_Accessories_0 = {};
        v7.Accessories = l_Accessories_0;
    end;
    return l_Accessories_0;
end;
v0.Exists = function(v10) --[[ Line: 30 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    local l_Type_0 = v10.Type;
    if l_Type_0 == nil then
        return false;
    else
        return v1.Exists(l_Type_0);
    end;
end;
v0.CanPurchase = function(v12) --[[ Line: 37 ]] --[[ Name: CanPurchase ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v12) then
        return false;
    else
        return not v1.Get(v12.Type).Restricted;
    end;
end;
v0.PlayerHas = function(v13, v14) --[[ Line: 43 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy)
    if not v14 then
        return false;
    elseif not v0.Exists(v13) then
        return false;
    else
        local l_Accessories_1 = v14.Accessories;
        if not l_Accessories_1 then
            l_Accessories_1 = {};
            v14.Accessories = l_Accessories_1;
        end;
        local l_l_Accessories_1_0 = l_Accessories_1;
        if l_l_Accessories_1_0 == nil then
            return false;
        else
            for _, v18 in ipairs(l_l_Accessories_1_0) do
                if v18 == v13.Type then
                    return true;
                end;
            end;
            return false;
        end;
    end;
end;
v0.Title = function(v19) --[[ Line: 59 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v19) then
        return nil;
    else
        return v19.Type;
    end;
end;
v0.Description = function(v20) --[[ Line: 64 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v20) then
        return nil;
    else
        return v1.GetStat(v20.Type, "Description");
    end;
end;
v0.CanGive = function(v21, v22) --[[ Line: 69 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v21) then
        return false;
    else
        return not v0.PlayerHas(v21, v22);
    end;
end;
v0.GetCost = function(v23, v24) --[[ Line: 74 ]] --[[ Name: GetCost ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v23) then
        return nil;
    else
        local l_Accessories_2 = v24.Accessories;
        if not l_Accessories_2 then
            l_Accessories_2 = {};
            v24.Accessories = l_Accessories_2;
        end;
        local _ = l_Accessories_2[v23.Type] or false;
        if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
            return nil;
        else
            local v27 = v1.GetStat(v23.Type, "Cost");
            l_Accessories_2 = v1.GetStat(v23.Type, "Ingredients");
            local v28 = {
                Category = "Honey", 
                Amount = v27
            };
            if not l_Accessories_2 then
                return v28;
            else
                local v29 = {
                    v28
                };
                for _, v31 in ipairs(l_Accessories_2) do
                    table.insert(v29, {
                        Category = "Eggs", 
                        Type = v31[1], 
                        Amount = v31[2]
                    });
                end;
                return v29;
            end;
        end;
    end;
end;
v0.Give = function(v32, v33, v34) --[[ Line: 127 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v2 (copy), v3 (copy)
    if not v33 then
        return false;
    elseif not v0.Exists(v32) then
        return false;
    elseif v0.PlayerHas(v32, v33) then
        return false;
    else
        local l_Accessories_3 = v33.Accessories;
        if not l_Accessories_3 then
            l_Accessories_3 = {};
            v33.Accessories = l_Accessories_3;
        end;
        table.insert(l_Accessories_3, v32.Type);
        if not v32.Mute then
            if v34 then
                v2.ServerCall("ServerItemPackEvent", v34, "Give", v32);
            else
                v3:Push("Received " .. v32.Type);
            end;
        end;
        return true;
    end;
end;
v0.Take = function(v36, v37) --[[ Line: 147 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    if not v37 then
        return false;
    elseif not v0.PlayerHas(v36, v37) then
        return false;
    else
        local l_Accessories_4 = v37.Accessories;
        if not l_Accessories_4 then
            l_Accessories_4 = {};
            v37.Accessories = l_Accessories_4;
        end;
        local l_l_Accessories_4_0 = l_Accessories_4;
        for v40, v41 in ipairs(l_l_Accessories_4_0) do
            if v41 == v36.Type then
                table.remove(l_l_Accessories_4_0, v40);
                return true;
            end;
        end;
        return false;
    end;
end;
local function v50(v42, v43) --[[ Line: 162 ]] --[[ Name: unequipModel ]]
    -- upvalues: v1 (copy)
    if v43 == nil then
        return true;
    else
        local l_Character_0 = v43.Character;
        if l_Character_0 == nil then
            return true;
        else
            local v45 = v1.Get(v42);
            if v45.Models then
                for _, v47 in ipairs(v45.Models) do
                    local l_l_Character_0_FirstChild_0 = l_Character_0:FindFirstChild(v47.Name);
                    if l_l_Character_0_FirstChild_0 ~= nil then
                        l_l_Character_0_FirstChild_0:Destroy();
                    end;
                end;
                return true;
            else
                local l_l_Character_0_FirstChild_1 = l_Character_0:FindFirstChild(v42);
                if l_l_Character_0_FirstChild_1 ~= nil then
                    l_l_Character_0_FirstChild_1:Destroy();
                end;
                return true;
            end;
        end;
    end;
end;
local function v59(v51, v52) --[[ Line: 186 ]] --[[ Name: equipModel ]]
    -- upvalues: v50 (copy), v1 (copy)
    v50(v51, v52);
    if v52 == nil then
        return true;
    else
        local l_Character_1 = v52.Character;
        if l_Character_1 == nil then
            return true;
        else
            local l_Humanoid_0 = l_Character_1:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_0 == nil then
                return true;
            else
                local v55, v56 = v1.Make(v51);
                if v56 then
                    for _, v58 in ipairs(v55) do
                        l_Humanoid_0:AddAccessory(v58);
                    end;
                    return;
                else
                    l_Humanoid_0:AddAccessory(v55);
                    return;
                end;
            end;
        end;
    end;
end;
v0.Equippable = function(v60) --[[ Line: 215 ]] --[[ Name: Equippable ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v60) then
        return false;
    else
        return true;
    end;
end;
v0.PlayerHasEquipped = function(v61, v62) --[[ Line: 221 ]] --[[ Name: PlayerHasEquipped ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v62 or not v0.Exists(v61) then
        return false;
    else
        local _ = v61.Type;
        local l_EquippedAccessories_1 = v62.EquippedAccessories;
        if not l_EquippedAccessories_1 then
            l_EquippedAccessories_1 = {};
            v62.EquippedAccessories = l_EquippedAccessories_1;
        end;
        return l_EquippedAccessories_1[v1.Get(v61.Type).Slot] == v61.Type;
    end;
end;
v0.PurchaseEffect = function(v65, v66, v67) --[[ Line: 244 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v65) then
        return nil;
    else
        local v68 = v1.Get(v65.Type);
        if v68.PurchaseEffect then
            v68.PurchaseEffect(v65, v66, v67);
        end;
        return v0.Equip(v65, v66, v67);
    end;
end;
v0.Unequip = function(v69, v70, v71) --[[ Line: 257 ]] --[[ Name: Unequip ]]
    -- upvalues: v0 (copy), v1 (copy), v50 (copy)
    if not v70 then
        return false;
    elseif not v0.Exists(v69) then
        return false;
    else
        local l_Type_2 = v69.Type;
        local l_EquippedAccessories_2 = v70.EquippedAccessories;
        if not l_EquippedAccessories_2 then
            l_EquippedAccessories_2 = {};
            v70.EquippedAccessories = l_EquippedAccessories_2;
        end;
        local l_l_EquippedAccessories_2_0 = l_EquippedAccessories_2;
        l_EquippedAccessories_2 = v1.Get(l_Type_2);
        if l_l_EquippedAccessories_2_0[l_EquippedAccessories_2.Slot] ~= l_Type_2 then
            return false;
        else
            l_l_EquippedAccessories_2_0[l_EquippedAccessories_2.Slot] = nil;
            v70.SessionAccessories[l_EquippedAccessories_2.Slot] = nil;
            if v71 then
                require(game.ServerStorage.AccessoryTools).RemoveBuffs(v71, l_Type_2);
                v50(l_Type_2, v71);
            else
                require(game.ReplicatedStorage.GateManager).UpdateGateColors();
            end;
            return true;
        end;
    end;
end;
v0.Equip = function(v75, v76, v77) --[[ Line: 301 ]] --[[ Name: Equip ]]
    -- upvalues: v0 (copy), v1 (copy), v59 (copy)
    if not v76 then
        return false;
    elseif not v0.Exists(v75) then
        return false;
    elseif not v0.PlayerHas(v75, v76) then
        return false;
    else
        local l_Type_3 = v75.Type;
        local l_EquippedAccessories_3 = v76.EquippedAccessories;
        if not l_EquippedAccessories_3 then
            l_EquippedAccessories_3 = {};
            v76.EquippedAccessories = l_EquippedAccessories_3;
        end;
        local l_l_EquippedAccessories_3_0 = l_EquippedAccessories_3;
        l_EquippedAccessories_3 = v1.Get(l_Type_3);
        local v81 = l_l_EquippedAccessories_3_0[l_EquippedAccessories_3.Slot];
        if v77 then
            if v81 ~= l_Type_3 and v81 ~= nil and not v0.Unequip({
                Type = v81
            }, v76, v77) then
                return false;
            else
                l_l_EquippedAccessories_3_0[l_EquippedAccessories_3.Slot] = l_Type_3;
                if v76.SessionAccessories[l_EquippedAccessories_3.Slot] ~= l_Type_3 then
                    v76.SessionAccessories[l_EquippedAccessories_3.Slot] = l_Type_3;
                    require(game.ServerStorage.AccessoryTools).AddBuffs(v77, l_Type_3);
                end;
                v59(l_Type_3, v77);
                require(game.ServerStorage.StickerUtils.WalkingStickerManager).InitPrizeDefs(v77);
            end;
        else
            l_l_EquippedAccessories_3_0[l_EquippedAccessories_3.Slot] = l_Type_3;
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end;
        return true;
    end;
end;
return v0;
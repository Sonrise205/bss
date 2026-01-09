local v0 = {};
local v1 = require(game.ReplicatedStorage.Backpacks);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = require(game.ReplicatedStorage.AlertBoxes);
v0.Exists = function(v4) --[[ Line: 11 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    local l_Type_0 = v4.Type;
    if l_Type_0 == nil then
        return false;
    else
        return v1.Exists(l_Type_0);
    end;
end;
v0.PlayerHas = function(v6, v7) --[[ Line: 17 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy)
    if not v7 then
        return false;
    elseif not v0.Exists(v6) then
        return false;
    else
        local l_Backpacks_0 = v7.Backpacks;
        if l_Backpacks_0 == nil then
            return false;
        else
            for _, v10 in ipairs(l_Backpacks_0) do
                if v10 == v6.Type then
                    return true;
                end;
            end;
            return false;
        end;
    end;
end;
v0.Title = function(v11) --[[ Line: 28 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v11) then
        return nil;
    else
        return v11.Type;
    end;
end;
v0.Description = function(v12) --[[ Line: 33 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v12) then
        return nil;
    else
        return v1.GetStat(v12.Type, "Description");
    end;
end;
v0.GetCost = function(v13, _) --[[ Line: 38 ]] --[[ Name: GetCost ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v13) then
        return nil;
    else
        local v15 = v1.GetStat(v13.Type, "Cost");
        return {
            Category = "Honey", 
            Amount = v15
        };
    end;
end;
v0.CanGive = function(v16, v17) --[[ Line: 44 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v16) then
        return false;
    else
        return not v0.PlayerHas(v16, v17);
    end;
end;
v0.Give = function(v18, v19, v20) --[[ Line: 49 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v2 (copy), v3 (copy)
    if not v19 then
        return false;
    elseif not v0.Exists(v18) then
        return false;
    elseif v0.PlayerHas(v18, v19) then
        return false;
    else
        table.insert(v19.Backpacks, v18.Type);
        if not v18.Mute then
            if v20 then
                v2.ServerCall("ServerItemPackEvent", v20, "Give", v18);
            else
                v3:Push("Received " .. v18.Type);
            end;
        end;
        return true;
    end;
end;
v0.Take = function(v21, v22) --[[ Line: 74 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    if not v0.PlayerHas(v21, v22) then
        return false;
    else
        local l_Backpacks_1 = v22.Backpacks;
        for v24, v25 in ipairs(l_Backpacks_1) do
            if v25 == v21.Type then
                table.remove(l_Backpacks_1, v24);
                return true;
            end;
        end;
        return false;
    end;
end;
local function _(v26, v27) --[[ Line: 87 ]] --[[ Name: unequipModel ]]
    if v27 == nil then
        return true;
    else
        local l_Character_0 = v27.Character;
        if l_Character_0 == nil then
            return true;
        else
            local l_l_Character_0_FirstChild_0 = l_Character_0:FindFirstChild(v26);
            if l_l_Character_0_FirstChild_0 ~= nil then
                l_l_Character_0_FirstChild_0:Destroy();
            end;
            return true;
        end;
    end;
end;
local function _(v31, v32) --[[ Line: 96 ]] --[[ Name: equipModel ]]
    -- upvalues: v1 (copy)
    if v32 ~= nil then
        local l_Character_1 = v32.Character;
        if l_Character_1 ~= nil then
            local l_l_Character_1_FirstChild_0 = l_Character_1:FindFirstChild(v31);
            if l_l_Character_1_FirstChild_0 ~= nil then
                l_l_Character_1_FirstChild_0:Destroy();
            end;
        end;
    end;
    if v32 == nil then
        return true;
    else
        local l_Character_2 = v32.Character;
        if l_Character_2 == nil then
            return true;
        else
            local l_Humanoid_0 = l_Character_2:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_0 == nil then
                return true;
            else
                l_Humanoid_0:AddAccessory((v1.Make(v31)));
                return;
            end;
        end;
    end;
end;
v0.Equippable = function(v38) --[[ Line: 113 ]] --[[ Name: Equippable ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v38) then
        return false;
    else
        return true;
    end;
end;
v0.PlayerHasEquipped = function(v39, v40) --[[ Line: 118 ]] --[[ Name: PlayerHasEquipped ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v39) then
        return false;
    else
        return v39.Type == v40.EquippedBackpack;
    end;
end;
v0.PurchaseEffect = function(v41, v42, v43) --[[ Line: 130 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy)
    return v0.Equip(v41, v42, v43);
end;
v0.Unequip = function(v44, v45, v46) --[[ Line: 137 ]] --[[ Name: Unequip ]]
    -- upvalues: v0 (copy)
    if not v45 then
        return false;
    elseif not v0.Exists(v44) then
        return false;
    else
        local l_Type_1 = v44.Type;
        if v45.EquippedBackpack ~= l_Type_1 then
            return false;
        else
            v45.EquippedBackpack = "None";
            if v46 ~= nil then
                local l_Character_3 = v46.Character;
                if l_Character_3 ~= nil then
                    local l_l_Character_3_FirstChild_0 = l_Character_3:FindFirstChild(l_Type_1);
                    if l_l_Character_3_FirstChild_0 ~= nil then
                        l_l_Character_3_FirstChild_0:Destroy();
                    end;
                end;
            end;
            return true;
        end;
    end;
end;
v0.Equip = function(v50, v51, v52) --[[ Line: 152 ]] --[[ Name: Equip ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v51 then
        return false;
    elseif not v0.Exists(v50) then
        return false;
    elseif not v0.PlayerHas(v50, v51) then
        return false;
    else
        local l_Type_2 = v50.Type;
        local l_EquippedBackpack_0 = v51.EquippedBackpack;
        if v52 and l_EquippedBackpack_0 == l_Type_2 then
            if v52 ~= nil then
                local l_Character_4 = v52.Character;
                if l_Character_4 ~= nil then
                    local l_l_Character_4_FirstChild_0 = l_Character_4:FindFirstChild(l_Type_2);
                    if l_l_Character_4_FirstChild_0 ~= nil then
                        l_l_Character_4_FirstChild_0:Destroy();
                    end;
                end;
            end;
            if v52 ~= nil then
                local l_Character_5 = v52.Character;
                if l_Character_5 ~= nil then
                    local l_Humanoid_1 = l_Character_5:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_1 ~= nil then
                        l_Humanoid_1:AddAccessory((v1.Make(l_Type_2)));
                    end;
                end;
            end;
            return true;
        else
            if v52 and l_EquippedBackpack_0 ~= "None" then
                v0.Unequip({
                    Type = l_EquippedBackpack_0
                }, v51, v52);
            end;
            v51.EquippedBackpack = l_Type_2;
            if v52 then
                local l_Pollen_0 = v51.Pollen;
                local v60 = require(game.ServerStorage.PollenTools).GetCapacity(v52);
                if v60 < l_Pollen_0 then
                    v51.Pollen = v60;
                    if v52 ~= nil then
                        local _ = v52.leaderstats;
                        local l_Pollen_1 = v52.leaderstats:FindFirstChild("Pollen");
                        if l_Pollen_1 ~= nil then
                            l_Pollen_1.Value = v51.Pollen;
                        end;
                    end;
                end;
                if v52 ~= nil then
                    local l_Character_6 = v52.Character;
                    if l_Character_6 ~= nil then
                        local l_l_Character_6_FirstChild_0 = l_Character_6:FindFirstChild(l_Type_2);
                        if l_l_Character_6_FirstChild_0 ~= nil then
                            l_l_Character_6_FirstChild_0:Destroy();
                        end;
                    end;
                end;
                if v52 ~= nil then
                    local l_Character_7 = v52.Character;
                    if l_Character_7 ~= nil then
                        local l_Humanoid_2 = l_Character_7:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_2 ~= nil then
                            l_Humanoid_2:AddAccessory((v1.Make(l_Type_2)));
                        end;
                    end;
                end;
            end;
            return true;
        end;
    end;
end;
return v0;
local v0 = {};
local v1 = require(game.ReplicatedStorage.Parachutes);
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
        local l_Parachutes_0 = v7.Parachutes;
        if l_Parachutes_0 == nil then
            return false;
        else
            for _, v10 in ipairs(l_Parachutes_0) do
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
    elseif require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    else
        local v15 = v1.GetStat(v13.Type, "Cost");
        return {
            Category = "Honey", 
            Amount = v15
        };
    end;
end;
v0.CanGive = function(v16, v17) --[[ Line: 52 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v16) then
        return false;
    else
        return not v0.PlayerHas(v16, v17);
    end;
end;
v0.Give = function(v18, v19, v20) --[[ Line: 57 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v2 (copy), v3 (copy)
    if not v0.Exists(v18) then
        return false;
    elseif v0.PlayerHas(v18, v19) then
        return false;
    else
        table.insert(v19.Parachutes, v18.Type);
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
v0.Take = function(v21, v22) --[[ Line: 81 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    if not v0.PlayerHas(v21, v22) then
        return false;
    else
        local l_Parachutes_1 = v22.Parachutes;
        for v24, v25 in ipairs(l_Parachutes_1) do
            if v25 == v21.Type then
                table.remove(l_Parachutes_1, v24);
                return true;
            end;
        end;
        return false;
    end;
end;
v0.Equippable = function(v26) --[[ Line: 120 ]] --[[ Name: Equippable ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v26) then
        return false;
    else
        return true;
    end;
end;
v0.PlayerHasEquipped = function(v27, v28) --[[ Line: 125 ]] --[[ Name: PlayerHasEquipped ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v27) then
        return false;
    else
        return v27.Type == v28.EquippedParachute;
    end;
end;
v0.PurchaseEffect = function(v29, v30, v31) --[[ Line: 137 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy)
    return v0.Equip(v29, v30, v31);
end;
v0.Unequip = function(v32, v33, _) --[[ Line: 144 ]] --[[ Name: Unequip ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v32) then
        return false;
    elseif v32.Type ~= v33.EquippedParachute then
        return false;
    else
        v33.EquippedParachute = "None";
        return true;
    end;
end;
v0.Equip = function(v35, v36, v37) --[[ Line: 159 ]] --[[ Name: Equip ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v35) then
        return false;
    elseif not v0.PlayerHas(v35, v36) then
        return false;
    else
        local l_Type_1 = v35.Type;
        local l_EquippedParachute_0 = v36.EquippedParachute;
        if v37 and l_EquippedParachute_0 ~= "None" then
            v0.Unequip({
                Type = l_EquippedParachute_0
            }, v36, v37);
        end;
        v36.EquippedParachute = l_Type_1;
        if not v37 then

        end;
        return true;
    end;
end;
return v0;
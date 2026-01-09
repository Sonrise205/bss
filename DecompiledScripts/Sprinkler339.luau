local v0 = {};
local v1 = require(game.ReplicatedStorage.Sprinklers);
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
        local l_Sprinklers_0 = v7.Sprinklers;
        if l_Sprinklers_0 == nil then
            return false;
        else
            for _, v10 in ipairs(l_Sprinklers_0) do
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
v0.PurchaseRequirements = function(v13, _) --[[ Line: 38 ]] --[[ Name: PurchaseRequirements ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v13) then
        return nil;
    else
        return v1.Get(v13.Type).Requirements;
    end;
end;
v0.GetCost = function(v15, _) --[[ Line: 57 ]] --[[ Name: GetCost ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v15) then
        return nil;
    elseif require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    else
        local v17 = v1.GetStat(v15.Type, "Cost");
        return {
            Category = "Honey", 
            Amount = v17
        };
    end;
end;
v0.CanGive = function(v18, v19) --[[ Line: 70 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v18) then
        return false;
    else
        return not v0.PlayerHas(v18, v19);
    end;
end;
v0.Give = function(v20, v21, v22) --[[ Line: 75 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v2 (copy), v3 (copy)
    if not v0.Exists(v20) then
        return false;
    elseif v0.PlayerHas(v20, v21) then
        return false;
    else
        table.insert(v21.Sprinklers, v20.Type);
        if not v20.Mute then
            if v22 then
                v2.ServerCall("ServerItemPackEvent", v22, "Give", v20);
            else
                v3:Push("Received " .. v20.Type);
            end;
        end;
        return true;
    end;
end;
v0.Take = function(v23, v24) --[[ Line: 98 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    if not v0.PlayerHas(v23, v24) then
        return false;
    else
        local l_Sprinklers_1 = v24.Sprinklers;
        for v26, v27 in ipairs(l_Sprinklers_1) do
            if v27 == v23.Type then
                table.remove(l_Sprinklers_1, v26);
                return true;
            end;
        end;
        return false;
    end;
end;
v0.Equippable = function(v28) --[[ Line: 111 ]] --[[ Name: Equippable ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v28) then
        return false;
    else
        return true;
    end;
end;
v0.PlayerHasEquipped = function(v29, v30) --[[ Line: 116 ]] --[[ Name: PlayerHasEquipped ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v29) then
        return false;
    else
        return v29.Type == v30.EquippedSprinkler;
    end;
end;
v0.PurchaseEffect = function(v31, v32, v33) --[[ Line: 128 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy)
    return v0.Equip(v31, v32, v33);
end;
v0.Unequip = function(v34, v35, v36) --[[ Line: 134 ]] --[[ Name: Unequip ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v34) then
        return false;
    elseif v34.Type ~= v35.EquippedSprinkler then
        return false;
    else
        v35.EquippedSprinkler = "None";
        if v36 then
            require(game.ServerStorage.SprinklerManager).DestroyForPlayer(v36);
        end;
        return true;
    end;
end;
v0.Equip = function(v37, v38, v39) --[[ Line: 155 ]] --[[ Name: Equip ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v37) then
        return false;
    elseif not v0.PlayerHas(v37, v38) then
        return false;
    else
        local l_Type_1 = v37.Type;
        local _ = v38.EquippedSprinkler;
        v38.EquippedSprinkler = l_Type_1;
        if v39 then
            require(game.ServerStorage.SprinklerManager).DestroyForPlayer(v39);
            if l_Type_1 ~= "None" then

            end;
            if not v38.Eggs.SprinklerBuilder or v38.Eggs.SprinklerBuilder <= 0 then
                require(game.ReplicatedStorage.ItemPackages).Give({
                    Category = "Eggs", 
                    Type = "SprinklerBuilder", 
                    Amount = 1
                }, v38, v39);
            end;
        end;
        return true;
    end;
end;
return v0;
local v0 = {};
local v1 = require(game.ReplicatedStorage.Cubs.CubSkins);
local v2 = require(game.ReplicatedStorage.StatTools);
local v3 = require(game.ReplicatedStorage.Events);
local v4 = require(game.ReplicatedStorage.AlertBoxes);
v0.Exists = function(v5) --[[ Line: 15 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    local l_Type_0 = v5.Type;
    if l_Type_0 == nil then
        return false;
    else
        return v1.GetType(l_Type_0) ~= nil;
    end;
end;
v0.PlayerHas = function(v7, v8) --[[ Line: 21 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy), v2 (copy)
    if not v8 then
        return false;
    elseif not v0.Exists(v7) then
        print("does not exist", v7);
        return false;
    else
        return (v2.HasCubSkin(v8, v7.Type));
    end;
end;
v0.Title = function(v9) --[[ Line: 35 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v9) then
        return nil;
    elseif v9.Type == "Black" then
        return "Cub Buddy";
    else
        return v9.Type .. " Cub Skin";
    end;
end;
v0.Description = function(v10) --[[ Line: 46 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v10) then
        return nil;
    else
        return "A baby bear who follows you around, collecting Tokens and occasionally granting gifts!";
    end;
end;
v0.GetCost = function(v11, _) --[[ Line: 51 ]] --[[ Name: GetCost ]]
    if v11.Type == "Black" then
        return {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 2000
        };
    else
        return nil;
    end;
end;
v0.CanGive = function(v13, v14) --[[ Line: 63 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v13) then
        return false;
    else
        return not v0.PlayerHas(v13, v14);
    end;
end;
v0.CanPurchase = function(v15, v16) --[[ Line: 69 ]] --[[ Name: CanPurchase ]]
    -- upvalues: v0 (copy)
    if v15.Type ~= "Black" then
        return false;
    elseif v0.PlayerHas(v15, v16) then
        return false;
    else
        return true;
    end;
end;
v0.Give = function(v17, v18, v19) --[[ Line: 77 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v4 (copy), v3 (copy)
    local v20 = nil;
    v20 = v19 and "Server" or "Client";
    if not v0.Exists(v17) then
        return false;
    else
        if not v19 then
            local v21 = nil;
            if v17.Type == "Black" then
                v21 = "+1 Cub Buddy";
            end;
            if v21 then
                local v22 = v17.VisibleSource or v17.Source;
                if v22 and not v17.SilenceSource then
                    v21 = v21 .. " (from " .. v22 .. ")";
                end;
                local v23 = true;
                if v17.Logged ~= nil then
                    v23 = v17.Logged == true;
                end;
                v4:Push(v21, nil, nil, not v23, false);
            end;
        end;
        if v0.PlayerHas(v17, v18) then
            print("player already has ", v17);
            return false;
        else
            if v19 then
                local v24 = require(game.ServerStorage.CubManager);
                if not v24.GetEquippedCubFile(v19) then
                    if v17.Type == "Black" then
                        v24.GiveNewCub(v19, "Basic", v17.Type, false);
                        local v25, _, v27 = require(game.ReplicatedStorage.Stickers).GetTypesInBookMap(v18);
                        if v27["Cub Skin"] and v27["Cub Skin"] > 0 then
                            local v28 = require(game.ReplicatedStorage.Cubs.CubSkins);
                            for v29, _ in pairs(v28.GetTypes()) do
                                if v29 ~= "Black" then
                                    local v31 = v29 .. " Cub Skin";
                                    if v25[v31] and v25[v31] > 0 then
                                        print("gave skin for CUB ", v29);
                                        v24.GiveSkin(v19, v29);
                                    end;
                                end;
                            end;
                        end;
                    else
                        v24.GiveSkin(v19, v17.Type);
                    end;
                else
                    v24.GiveSkin(v19, v17.Type);
                end;
                if not v17.Mute then
                    v3.ServerCall("ServerItemPackEvent", v19, "Give", v17);
                end;
            end;
            return true;
        end;
    end;
end;
v0.Take = function(v32, v33, v34) --[[ Line: 177 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy), v2 (copy)
    if not v0.PlayerHas(v32, v33) then
        return false;
    else
        if v0.PlayerHasEquipped(v32, v33, v34) then
            v0.Unequip(v32, v33, v34);
        end;
        v2.RemoveCubSkin(v33, v32.Type);
        if v34 then

        end;
        return false;
    end;
end;
v0.Equippable = function(v35) --[[ Line: 196 ]] --[[ Name: Equippable ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v35) then
        return false;
    else
        return true;
    end;
end;
v0.PlayerHasEquipped = function(v36, v37) --[[ Line: 201 ]] --[[ Name: PlayerHasEquipped ]]
    -- upvalues: v0 (copy), v2 (copy)
    if not v0.Exists(v36) then
        return false;
    else
        local v38 = v2.GetEquippedCubFile(v37);
        if not v38 then
            return false;
        else
            return v38.Skin == v36.Type;
        end;
    end;
end;
v0.PurchaseEffect = function(v39, v40, v41) --[[ Line: 216 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy)
    if v41 and v39.Type == "Black" then
        require(game.ServerStorage.PlayerTools).SetFlag(v41, "CubFromTickets");
    end;
    return v0.Equip(v39, v40, v41);
end;
v0.Unequip = function(v42, _, v44) --[[ Line: 231 ]] --[[ Name: Unequip ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v42) then
        return false;
    else
        local _ = v42.Type;
        if v44 then
            require(game.ServerStorage.CubManager).EquipSkin(v44, "Black", true);
        end;
        return true;
    end;
end;
v0.Equip = function(v46, v47, v48) --[[ Line: 249 ]] --[[ Name: Equip ]]
    -- upvalues: v0 (copy)
    print("equipping cub ", v46);
    if not v0.Exists(v46) then
        return false;
    elseif v46.Type ~= "Black" and not v0.PlayerHas({
        Category = "CubBuddy", 
        Type = "Black"
    }, v47) then
        print("player doesnt have black cub?");
        return false;
    elseif not v0.PlayerHas(v46, v47) then
        print("player doesnt have cub", v46);
        return false;
    else
        if v48 then
            print("equipping cub 2 ", v46);
            require(game.ServerStorage.CubManager).EquipSkin(v48, v46.Type, true);
        end;
        return true;
    end;
end;
return v0;
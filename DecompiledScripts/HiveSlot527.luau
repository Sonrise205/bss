local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.AlertBoxes);
local _ = require(game.ReplicatedStorage.ParticleTools);
v0.Exists = function(v4) --[[ Line: 11 ]] --[[ Name: Exists ]]
    return math.floor(v4.Amount + 0.5) >= 0;
end;
v0.PlayerHas = function(v5, v6) --[[ Line: 19 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v5) then
        return false;
    else
        return v6.UnlockedCells >= v5.Amount;
    end;
end;
v0.CanGive = function(v7, v8) --[[ Line: 27 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v8 then
        return false;
    elseif not v0.Exists(v7) then
        return false;
    else
        return v8.UnlockedCells + v7.Amount <= 50;
    end;
end;
local function v17(v9, v10) --[[ Line: 39 ]] --[[ Name: hiveSlotCost ]]
    if v10 == nil then
        v10 = 1;
    end;
    local function v14(v11) --[[ Line: 43 ]] --[[ Name: price ]]
        local v12 = 3000000;
        local v13 = 0;
        while v13 < v11 - 1 do
            if v11 <= 15 then
                v12 = v12 + v12 * 0.25 + v12 / (v13 + 1) + 1000000;
            else
                v12 = v12 + v12 * (0.24 + 0.35 * math.pow((v11 - 15) / 10, 1.2)) + v12 / (v13 + 1) + 1000000;
            end;
            v13 = v13 + 1;
        end;
        return v12;
    end;
    local v15 = 0;
    for v16 = v9, v9 + v10 - 1 do
        v15 = v15 + v14(v16);
    end;
    v15 = math.floor(v15 + 0.5);
    return {
        Category = "Honey", 
        Amount = v15
    };
end;
v0.GetCost = function(v18, v19) --[[ Line: 106 ]] --[[ Name: GetCost ]]
    -- upvalues: v17 (copy)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    else
        local v20 = math.floor(v18.Amount + 0.5);
        if v20 < 1 then
            v20 = 1;
        end;
        if v20 > 1000 then
            return 1e999;
        else
            local v21 = v19.Totals.Purchases.HiveSlots or 0;
            return (v17(1 + v21, v20));
        end;
    end;
end;
v0.Title = function(v22) --[[ Line: 148 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v22) then
        return nil;
    else
        local _ = nil;
        if v22.Amount > 1 then
            return v22.Amount .. " Hive Slots";
        else
            return "Hive Slot";
        end;
    end;
end;
v0.Description = function(v24) --[[ Line: 160 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v24) then
        return nil;
    else
        return "Increases the capacity of your hive, allowing you to hatch an additional bee!";
    end;
end;
v0.PurchaseEffect = function(v25, v26, _) --[[ Line: 168 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy)
    if not v26 or not v0.Exists(v25) then
        return false;
    else
        local l_HiveSlots_0 = v26.Totals.Purchases.HiveSlots;
        if l_HiveSlots_0 == nil then
            l_HiveSlots_0 = 0;
        end;
        v26.Totals.Purchases.HiveSlots = l_HiveSlots_0 + math.floor(v25.Amount + 0.5);
        return true;
    end;
end;
v0.Give = function(v29, v30, v31) --[[ Line: 184 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v1 (copy), v2 (copy)
    if not v30 then
        return false;
    elseif not v0.Exists(v29) then
        return false;
    else
        local v32 = math.floor(v29.Amount + 0.5);
        if v32 <= 0 then
            return false;
        else
            v30.UnlockedCells = v30.UnlockedCells + v32;
            if v31 then
                require(game.ServerStorage.HoneycombManager):UpdateLockedCells(v31);
            end;
            if not v29.Mute then
                if v31 then
                    v1.ServerCall("ServerItemPackEvent", v31, "Give", v29);
                elseif v32 > 0 then
                    local v33 = "+" .. v32 .. " Hive Slot";
                    v2:Push(v33);
                end;
            end;
            return true;
        end;
    end;
end;
v0.Icon = function(_) --[[ Line: 239 ]] --[[ Name: Icon ]]
    return nil;
end;
v0.Take = function(v35, v36, v37) --[[ Line: 245 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v36 then
        return false;
    elseif not v0.PlayerHas(v35, v36) then
        return false;
    else
        v36.UnlockedCells = v36.UnlockedCells - v35.Amount;
        if not v35.Mute and v37 then
            require(game.ServerStorage.HoneycombManager):UpdateLockedCells(v37);
            v1.ServerCall("ServerItemPackEvent", v37, "Take", v35);
        end;
        return true;
    end;
end;
return v0;
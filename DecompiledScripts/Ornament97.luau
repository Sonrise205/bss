local v0 = {};
local v1 = require(game.ReplicatedStorage.XmasOrnamentTypes);
local v2 = require(game.ReplicatedStorage.XmasTreeTools);
local _ = require(game.ReplicatedStorage.StatTools);
local v4 = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.AlertBoxes);
v0.Exists = function(v6) --[[ Line: 20 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    local l_Type_0 = v6.Type;
    if l_Type_0 == nil then
        return false;
    else
        return v1.GetByName(l_Type_0) ~= nil;
    end;
end;
v0.PlayerHas = function(v8, v9) --[[ Line: 27 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy), v2 (copy)
    if not v9 then
        return false;
    elseif not v0.Exists(v8) then
        return false;
    else
        return (v2.StatsHasOrnament(v9, v8.Type));
    end;
end;
v0.Title = function(v10) --[[ Line: 36 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v10) then
        return nil;
    else
        return v10.Type .. " Ornament";
    end;
end;
v0.Description = function(v11) --[[ Line: 41 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v11) then
        return nil;
    else
        return v1.GetByName(v11.Type).Desc;
    end;
end;
v0.GetCost = function(_, _) --[[ Line: 46 ]] --[[ Name: GetCost ]]
    return nil;
end;
v0.CanGive = function(v14, _) --[[ Line: 52 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v14) then
        return false;
    else
        return true;
    end;
end;
v0.CanPurchase = function(_) --[[ Line: 60 ]] --[[ Name: CanPurchase ]]
    return false;
end;
v0.Give = function(v17, v18, v19) --[[ Line: 64 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v2 (copy), v1 (copy), v4 (copy)
    if not v0.Exists(v17) then
        return false;
    else
        v2.GiveStatsOrnament(v18, v17.Type);
        if v19 then
            require(game.ServerStorage.XmasTreeManager).Update(v19);
            if v19.Character then
                local v20 = v1.GetByName(v17.Type);
                require(game.ServerStorage.CharacterGui).DisplayPopUp(v19.Character, v20.Icon, "LargeLongDisplay");
            end;
            v4.ServerCall("ServerItemPackEvent", v19, "Give", v17);
        else
            local v21 = "+1 " .. v0.Title(v17);
            local v22 = v17.VisibleSource or v17.Source;
            if v22 and not v17.SilenceSource then
                v21 = v21 .. " (from " .. v22 .. ")";
            end;
            local v23 = true;
            if v17.Logged ~= nil then
                v23 = v17.Logged == true;
            end;
            require(game.ReplicatedStorage.AlertBoxes):Push(v21, nil, nil, not v23, false);
            v2.LocalQuestCompleteAnimation(v17.Type);
        end;
        return true;
    end;
end;
v0.Take = function(v24, v25, v26) --[[ Line: 137 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    if not v0.PlayerHas(v24, v25) then
        return false;
    else
        print("ability to take away ornaments not implemented");
        if v26 then

        end;
        return false;
    end;
end;
v0.Equippable = function(_) --[[ Line: 153 ]] --[[ Name: Equippable ]]
    return false;
end;
v0.PlayerHasEquipped = function(_, _) --[[ Line: 157 ]] --[[ Name: PlayerHasEquipped ]]
    return false;
end;
v0.PurchaseEffect = function(_, _, _) --[[ Line: 164 ]] --[[ Name: PurchaseEffect ]]
    return false;
end;
v0.Unequip = function(_, _, _) --[[ Line: 169 ]] --[[ Name: Unequip ]]
    return false;
end;
v0.Equip = function(_, _, _) --[[ Line: 174 ]] --[[ Name: Equip ]]
    return false;
end;
v0.Icon = function(v39) --[[ Line: 182 ]] --[[ Name: Icon ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v39) then
        return nil;
    else
        return v1.GetByName(v39.Type).Icon;
    end;
end;
return v0;
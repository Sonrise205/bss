local v0 = {};
local v1 = require(game.ReplicatedStorage.Amulets);
v0.Exists = function(v2) --[[ Line: 14 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    if not v2.Type then
        return nil;
    else
        local v3 = false;
        if v2.Mods ~= nil then
            v3 = v1.Exists(v2.Type);
        end;
        return v3;
    end;
end;
v0.CanPurchase = function(_, _) --[[ Line: 20 ]] --[[ Name: CanPurchase ]]
    return false;
end;
v0.PlayerHas = function(v6, v7) --[[ Line: 24 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v6) then
        return false;
    else
        local l_Amulets_0 = v7.Amulets;
        if not l_Amulets_0 then
            l_Amulets_0 = {};
            v7.Amulets = l_Amulets_0;
        end;
        local l_Type_0 = v6.Type;
        local v10 = l_Amulets_0[v1.GetGroup(l_Type_0)];
        if not v10 then
            return false;
        else
            return l_Type_0 == v10.Type;
        end;
    end;
end;
v0.Title = function(v11) --[[ Line: 43 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v11) then
        return nil;
    else
        return v11.Type;
    end;
end;
v0.Description = function(v12) --[[ Line: 48 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v12) then
        return nil;
    else
        return v1.ModsDescription(v12);
    end;
end;
v0.CanGive = function(v13, v14) --[[ Line: 59 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    local v15 = false;
    if v14 ~= nil then
        v15 = v0.Exists(v13);
    end;
    return v15;
end;
v0.GetCost = function(_, _) --[[ Line: 63 ]] --[[ Name: GetCost ]]
    return nil;
end;
v0.Give = function(v18, _, v20) --[[ Line: 67 ]] --[[ Name: Give ]]
    if v20 then
        require(game.ServerStorage.AmuletManager).GiveAmulet(v20, v18);
    end;
    return true;
end;
v0.Take = function(v21, v22, v23) --[[ Line: 87 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    if not v0.PlayerHas(v21, v22) then
        return false;
    else
        if v23 then
            require(game.ServerStorage.AmuletManager).TakeAmulet(v23, v21);
        end;
        return;
    end;
end;
v0.Icon = function(v24) --[[ Line: 101 ]] --[[ Name: Icon ]]
    -- upvalues: v1 (copy)
    if not v24.Type then
        return nil;
    else
        local v25 = v1.GetTypeDef(v24.Type);
        if not v25 then
            return nil;
        else
            return v25.Icon;
        end;
    end;
end;
v0.Equippable = function(_) --[[ Line: 108 ]] --[[ Name: Equippable ]]
    return false;
end;
v0.PlayerHasEquipped = function(_, _) --[[ Line: 112 ]] --[[ Name: PlayerHasEquipped ]]
    return false;
end;
v0.PurchaseEffect = function(_, _, _) --[[ Line: 116 ]] --[[ Name: PurchaseEffect ]]
    return false;
end;
v0.Unequip = function(_, _, _) --[[ Line: 120 ]] --[[ Name: Unequip ]]
    return false;
end;
return v0;
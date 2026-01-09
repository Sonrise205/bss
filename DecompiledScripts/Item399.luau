local v0 = {};
local v1 = require(game.ReplicatedStorage.ItemPackages);
v0.Validate = function(v2) --[[ Line: 20 ]] --[[ Name: Validate ]]
    return v2.Item ~= nil;
end;
v0.Effect = function(v3, v4) --[[ Line: 27 ]] --[[ Name: Effect ]]
    -- upvalues: v1 (copy)
    local v5 = require(game.ServerStorage.PlayerTools);
    if not v1.CanGive(v3.Item, v5.GetStats(v4.Player), v4.Player) then
        return "Can't give item";
    else
        local v6 = {};
        for v7, v8 in pairs(v3.Item) do
            v6[v7] = v8;
        end;
        if v6.Category == "Honey" then
            v6.Amount = math.floor(require(game.ServerStorage.StatModManager).Multiply(v4.Player, v6.Amount, "HoneyFromTokens") + 0.5);
        end;
        v6.Alert = true;
        if v3.LuckDependent and v3.Item.Amount then
            local v9 = require(game.ServerStorage.StatModManager).Get(v4.Player, "Luck");
            if v9 then
                v6.Amount = math.floor(v6.Amount * v9 + 0.5);
            end;
        end;
        if v3.ItemMultiplyByBeeLevel and v3.Bee and v3.Bee.File then
            v6.Amount = v6.Amount * v3.Bee.File.Lvl * v3.Bee.File.Lvl;
        end;
        v1.Give(v6, v4.Stats, v4.Player);
        return;
    end;
end;
v0.Description = function(_) --[[ Line: 80 ]] --[[ Name: Description ]]
    return "";
end;
local v11 = Color3.fromRGB(110, 244, 240);
v0.Visuals = function(v12, v13) --[[ Line: 87 ]] --[[ Name: Visuals ]]
    -- upvalues: v11 (copy), v1 (copy)
    if v12.Item and v12.Item.Category == "Buff" then
        return require(game.ReplicatedStorage.Collectibles.Buffs).Visuals({
            Buff = v12.Item.Type
        }, v13);
    else
        local v14 = nil;
        if v12.Item and v12.Item.Category == "Eggs" then
            local v15 = require(game.ReplicatedStorage.EggTypes).Get(v12.Item.Type);
            v14 = if not v15 then v11 else if v15.TokenColor then v15.TokenColor else v11;
        else
            v14 = if v12.Item and v12.Item.Category == "Beequip" then Color3.fromRGB(84, 255, 175) else if v12.Item and v12.Item.Category == "Sticker" then Color3.fromRGB(229, 255, 0) else Color3.fromRGB(223, 187, 27);
        end;
        return v14, v1.Icon(v12.Item), nil, v12.Glow or v12.Item.Glow, v12.Sparkles or v12.Item.Sparkles;
    end;
end;
v0.Sound = function(v16, v17) --[[ Line: 137 ]] --[[ Name: Sound ]]
    local l_Category_0 = v16.Item.Category;
    if l_Category_0 == "Honey" then
        return "rbxassetid://359623376";
    elseif l_Category_0 == "Eggs" then
        local v19 = require(game.ReplicatedStorage.EggTypes).Get(v16.Item.Type);
        if not v19 then
            return "rbxassetid://851699118";
        else
            return v19.CollectSound or "rbxassetid://851699118";
        end;
    elseif l_Category_0 == "Beequip" or l_Category_0 == "Sticker" then
        return "rbxassetid://851699118";
    elseif l_Category_0 == "Buff" then
        local v20 = {
            Buff = v16.Item.Type
        };
        return require(game.ReplicatedStorage.Collectibles.Buffs).Sound(v20, v17);
    else
        return nil;
    end;
end;
return v0;
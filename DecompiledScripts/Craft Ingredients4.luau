local _ = require(game.ReplicatedStorage.MonsterTypes);
local _ = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 8 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for Craft Ingredients task";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 17 ]] --[[ Name: UnitName ]]
        return "Ingredients Crafted";
    end, 
    Description = function(v4, v5) --[[ Line: 23 ]] --[[ Name: Description ]]
        local l_Amount_0 = v4.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v5);
        end;
        return "Craft " .. l_Amount_0 .. " Ingredients with the Blender.";
    end, 
    GetStat = function(_, v8) --[[ Line: 36 ]] --[[ Name: GetStat ]]
        local l_CraftedIngredients_0 = v8.Totals.CraftedIngredients;
        if not l_CraftedIngredients_0 then
            return 0;
        else
            return l_CraftedIngredients_0;
        end;
    end, 
    Fulfill = function(v10, v11) --[[ Line: 47 ]] --[[ Name: Fulfill ]]
        local v12 = require(game.ServerStorage.PlayerStatManager).GetStats(v11);
        if not v12 then
            return;
        else
            local v13 = (v12.Totals.CraftedIngredients or 0) + v10.Amount;
            v12.Totals.CraftedIngredients = v13;
            require(game.ServerStorage.PlayerTools).CacheReset(v11);
            return;
        end;
    end
};
local v0 = require(game.ReplicatedStorage.EggTypes);
local v1 = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 10 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for have item task";
        elseif not v2.Item then
            return false, "no item specified for have item task";
        else
            return true;
        end;
    end, 
    UnitName = function(v3) --[[ Line: 20 ]] --[[ Name: UnitName ]]
        -- upvalues: v0 (copy)
        return v0.Get(v3.Item).PluralDisplayName;
    end, 
    Description = function(v4, v5) --[[ Line: 28 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy), v1 (copy)
        if v4.DescriptionOverride then
            return v4.DescriptionOverride;
        else
            local _ = v0.Get(v4.Item);
            local l_Amount_0 = v4.Amount;
            if type(l_Amount_0) == "function" then
                l_Amount_0 = l_Amount_0(v5);
            end;
            local v8 = v0.Get(v4.Item);
            if l_Amount_0 == 1 then
                return "Obtain 1 " .. v8.DisplayName .. ".";
            else
                return "Obtain " .. v1(l_Amount_0) .. " " .. v8.PluralDisplayName .. ".";
            end;
        end;
    end, 
    GetStat = function(v9, v10, v11) --[[ Line: 56 ]] --[[ Name: GetStat ]]
        if v11 then
            return 0;
        else
            return v10.Eggs[v9.Item] or 0;
        end;
    end, 
    Fulfill = function(v12, v13) --[[ Line: 67 ]] --[[ Name: Fulfill ]]
        local v14 = require(game.ServerStorage.PlayerStatManager).GetStats(v13);
        if not v14 then
            return;
        else
            local l_Amount_1 = v12.Amount;
            if type(l_Amount_1) ~= "number" then
                l_Amount_1 = l_Amount_1(v14);
            end;
            local v16 = {
                Category = "Eggs", 
                Type = v12.Item, 
                Amount = l_Amount_1
            };
            require(game.ReplicatedStorage.ItemPackages).Give(v16, v14, v13);
            return;
        end;
    end
};
local _ = require(game.ReplicatedStorage.EggTypes);
local _ = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 9 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for equip beequip";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 18 ]] --[[ Name: UnitName ]]
        return "Beequips";
    end, 
    Description = function(v4, v5) --[[ Line: 24 ]] --[[ Name: Description ]]
        local l_Amount_0 = v4.Amount;
        l_Amount_0 = if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v5);
        if l_Amount_0 == 1 then
            return "Equip a Beequip to a Bee.";
        else
            return "Equip " .. l_Amount_0 .. " Beequips to Bees in your Hive.";
        end;
    end, 
    GetStat = function(_, v8, v9) --[[ Line: 42 ]] --[[ Name: GetStat ]]
        if v9 then
            return 0;
        else
            return (require(game.ReplicatedStorage.Beequips).CountEquipped(v8));
        end;
    end, 
    Fulfill = function(_, _) --[[ Line: 58 ]] --[[ Name: Fulfill ]]
        print("fulfill not implemented for task type Equip Beequips");
    end
};
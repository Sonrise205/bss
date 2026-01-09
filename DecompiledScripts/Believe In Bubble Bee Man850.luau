local _ = require(game.ReplicatedStorage.EggTypes);
return {
    Validate = function(_) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 12 ]] --[[ Name: UnitName ]]
        return "Belive In Bubble Bee Man";
    end, 
    Description = function(_, _) --[[ Line: 18 ]] --[[ Name: Description ]]
        return "Believe in Bubble Bee Man.";
    end, 
    GetStat = function(_, v6, v7) --[[ Line: 26 ]] --[[ Name: GetStat ]]
        if v7 then
            return 0;
        elseif require(game.ReplicatedStorage.StatTools).HasFlag(v6, "BeelieveInBBM") then
            return 1;
        else
            return 0;
        end;
    end, 
    Fulfill = function(_, v9) --[[ Line: 41 ]] --[[ Name: Fulfill ]]
        require(game.ServerStorage.PlayerTools).SetFlag(v9, "BeelieveInBBM");
    end
};
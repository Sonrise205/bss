return {
    Description = function(_) --[[ Line: 7 ]] --[[ Name: Description ]]
        return "";
    end, 
    Check = function(v1, v2) --[[ Line: 11 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.HoneycombFileTools).Count(v2.Honeycomb, v1) < v1.Amount;
    end
};
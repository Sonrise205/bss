return {
    Description = function(v0) --[[ Line: 7 ]] --[[ Name: Description ]]
        return "Obtain " .. v0.BeeType .. " Bee";
    end, 
    Check = function(v1, v2) --[[ Line: 11 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.StatTools).HasEventBee(v2, v1.BeeType);
    end
};
return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        return "Join the Group \"" .. v0.Group .. "\"";
    end, 
    Check = function(v1, v2) --[[ Line: 12 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.Groups).PlayerIsIn(v1.Group, v2);
    end
};
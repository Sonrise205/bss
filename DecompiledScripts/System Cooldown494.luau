return {
    Description = function(_) --[[ Line: 5 ]] --[[ Name: Description ]]
        return "";
    end, 
    Check = function(v1, v2) --[[ Line: 9 ]] --[[ Name: Check ]]
        return (require(game.ReplicatedStorage.StatTools).CheckCooldown(v2, v1.Tag, v1.Length));
    end
};
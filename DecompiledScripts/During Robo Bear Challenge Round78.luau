return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return "n/a";
    end, 
    Check = function(_, v2) --[[ Line: 12 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(v2);
    end
};
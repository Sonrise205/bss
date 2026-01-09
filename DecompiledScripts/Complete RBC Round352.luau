return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        return "Complete Round " .. v0.Round .. " in Robo Bear's Challenge";
    end, 
    Check = function(v1, v2) --[[ Line: 11 ]] --[[ Name: Check ]]
        local v3 = require(game.ReplicatedStorage.StatTools).GetRoboChallengeLog(v2);
        if not v3 then
            return false;
        else
            return (v3.HighestRound or 0) >= v1.Round;
        end;
    end
};
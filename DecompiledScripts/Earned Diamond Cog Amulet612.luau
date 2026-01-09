return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return "Earn a Diamond Cog Amulet";
    end, 
    Check = function(_, v2) --[[ Line: 11 ]] --[[ Name: Check ]]
        local v3 = require(game.ReplicatedStorage.StatTools).GetRoboChallengeLog(v2);
        if not v3 then
            return false;
        else
            return (v3.HighestRound or 0) >= 20;
        end;
    end
};
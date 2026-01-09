local _ = require(game.ReplicatedStorage.MonsterTypes);
local _ = {
    Werewolf = "Werewolves", 
    Mantis = "Mantises"
};
local _ = nil;
return {
    Validate = function(_) --[[ Line: 14 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 27 ]] --[[ Name: UnitName ]]
        return "Damage";
    end, 
    Description = function(v5, v6) --[[ Line: 32 ]] --[[ Name: Description ]]
        local l_Amount_0 = v5.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v6);
        end;
        return "Reach " .. require(game.ReplicatedStorage.NumberCommas)(l_Amount_0) .. " Damage Dealt to a Single Puffshroom.";
    end, 
    GetStat = function(_, v9, v10) --[[ Line: 45 ]] --[[ Name: GetStat ]]
        if v10 then
            return 0;
        else
            return (require(game.ReplicatedStorage.ChallengeTools).GetScore(v9, "DmgToAPuffshroom"));
        end;
    end, 
    Fulfill = function(v11, v12) --[[ Line: 62 ]] --[[ Name: Fulfill ]]
        local v13 = require(game.ServerStorage.PlayerTools).GetStats(v12);
        if not v13 then
            return;
        else
            require(game.ReplicatedStorage.ChallengeTools).RegisterScore(v13, "DmgToAPuffshroom", v11.Amount);
            return;
        end;
    end
};
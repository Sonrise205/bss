local v0 = nil;
v0 = {
    Validate = function(_) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 11 ]] --[[ Name: UnitName ]]
        return "Rounds";
    end, 
    Description = function(v3, _) --[[ Line: 17 ]] --[[ Name: Description ]]
        return "Complete Round " .. v3.Round .. " in Robo Bear's Challenge.";
    end, 
    GetStat = function(_, _) --[[ Line: 31 ]] --[[ Name: GetStat ]]
        return game.Workspace.Info.CogGame.CogsCollected.Value;
    end, 
    GetServerStat = function(_, _) --[[ Line: 40 ]] --[[ Name: GetServerStat ]]
        return game.Workspace.Info.CogGame.CogsCollected.Value;
    end, 
    GetGroupStat = function(v9, _) --[[ Line: 59 ]] --[[ Name: GetGroupStat ]]
        -- upvalues: v0 (ref)
        return v0.GetServerStat(v9);
    end, 
    Fulfill = function(_, _) --[[ Line: 65 ]] --[[ Name: Fulfill ]]

    end
};
return v0;
local v0 = nil;
v0 = {
    Validate = function(_) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 11 ]] --[[ Name: UnitName ]]
        return "Cogs";
    end, 
    Description = function(_, _) --[[ Line: 17 ]] --[[ Name: Description ]]
        return "Collect " .. game.Workspace.Info.CogGame.CogsToWin.Value .. " Hidden Cog Tokens.";
    end, 
    GetStat = function(_, _) --[[ Line: 33 ]] --[[ Name: GetStat ]]
        return game.Workspace.Info.CogGame.CogsCollected.Value;
    end, 
    GetServerStat = function(_, _) --[[ Line: 42 ]] --[[ Name: GetServerStat ]]
        return game.Workspace.Info.CogGame.CogsCollected.Value;
    end, 
    GetGroupStat = function(v9, _) --[[ Line: 61 ]] --[[ Name: GetGroupStat ]]
        -- upvalues: v0 (ref)
        return v0.GetServerStat(v9);
    end, 
    Fulfill = function(_, _) --[[ Line: 67 ]] --[[ Name: Fulfill ]]

    end
};
return v0;
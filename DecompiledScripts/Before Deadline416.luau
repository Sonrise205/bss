return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, _) --[[ Line: 11 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.OsTime)() < v1.Deadline;
    end
};
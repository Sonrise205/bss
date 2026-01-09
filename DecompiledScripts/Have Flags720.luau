return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, v2) --[[ Line: 11 ]] --[[ Name: Check ]]
        return (require(game.ReplicatedStorage.StatTools).HasFlags(v2, v1.Flags));
    end
};
return {
    Base = function(_) --[[ Line: 9 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(_, _) --[[ Line: 11 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Effect = function(_, _, v5, _, v7) --[[ Line: 18 ]] --[[ Name: Effect ]]
        if v5 and v7 <= 0.001 then
            require(game.ServerStorage.AbilityUtils.Gummyballer).ResizePlayerTools(v5, 0);
        end;
    end
};
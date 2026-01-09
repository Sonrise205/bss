return function(v0) --[[ Line: 2 ]]
    if require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(v0) then
        return;
    else
        require(game.ServerStorage.GameEffectsServer).Run({
            Player = v0, 
            Type = "MythicMeteorShower"
        });
        return;
    end;
end;
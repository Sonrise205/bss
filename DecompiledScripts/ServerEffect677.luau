local _ = script.Parent;
return function(v1) --[[ Line: 4 ]]
    if require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(v1) then
        print("RBC is running?");
        return;
    else
        require(game.ServerStorage.PollenTools).InstantConvert(v1);
        require(game.ServerStorage.Challenges.AntHillChallenge).Start(script.Parent, v1);
        print("Ant Challenge should have started");
        return;
    end;
end;
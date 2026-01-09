return function() --[[ Line: 3 ]] --[[ Name: getMsg ]]
    if require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
        return "You Can't Use This During a Robo Bear Challenge Round", "Red", true, true;
    else
        return "Summon a Mythic Meteor Shower";
    end;
end;
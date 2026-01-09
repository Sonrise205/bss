return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "These Stick Nymphs aren't in a good mood. You sense a bit of jealousy...", "Red", true, true;
    else
        return "The Nymphs are pleased with their hats! Now Festive Nymphs may spawn during challenges you start.", nil, true, true;
    end;
end;
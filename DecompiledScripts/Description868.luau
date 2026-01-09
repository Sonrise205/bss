return function(v0) --[[ Line: 1 ]] --[[ Name: getDesc ]]
    local v1 = require(script.Parent.Cost)(v0);
    if not v1 then
        return "Unlock A Bee (Max Bees Unlocked)";
    else
        return "Unlock A Bee (" .. require(game.ReplicatedStorage.NumberCommas)(v1.Amount) .. " Bricks \240\159\167\177)";
    end;
end;
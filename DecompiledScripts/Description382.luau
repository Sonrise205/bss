return function(v0) --[[ Line: 1 ]] --[[ Name: getDesc ]]
    local v1, v2 = require(script.Parent.Cost)(v0);
    if not v1 then
        return "Level Up Rental Bees (" .. v2 .. ")";
    else
        return "Level Up Rental Bees (" .. require(game.ReplicatedStorage.NumberCommas)(v1.Amount) .. " Bricks \240\159\167\177)";
    end;
end;
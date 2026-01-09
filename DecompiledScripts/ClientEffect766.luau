return function() --[[ Line: 3 ]]
    local v0 = require(game.ReplicatedStorage.ClientScripts.LocalPartTools);
    spawn(function() --[[ Line: 9 ]]
        -- upvalues: v0 (copy)
        v0.AnimatePresentOpening(script.Parent.Present);
    end);
end;
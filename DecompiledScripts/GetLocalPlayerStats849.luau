local v0 = require(game.ReplicatedStorage.ClientStatCache);
return function() --[[ Line: 3 ]] --[[ Name: get ]]
    -- upvalues: v0 (copy)
    local v1 = v0:Get();
    if v1 then
        return v1;
    else
        while v1 == nil do
            v1 = v0:Get();
        end;
        return v1;
    end;
end;
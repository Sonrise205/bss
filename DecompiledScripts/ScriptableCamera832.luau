local v0 = require(script.Parent);
return function() --[[ Line: 3 ]] --[[ Name: CreateScriptableCamera ]]
    -- upvalues: v0 (copy)
    local v1 = v0();
    v1.Update = function(_) --[[ Line: 6 ]] --[[ Name: Update ]]

    end;
    return v1;
end;
return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        local l_Value_0 = script.Parent.CutoffCount.Value;
        if v0.Eggs.AntPass and l_Value_0 <= v0.Eggs.AntPass then
            return "You Already Have " .. l_Value_0 .. " or More Ant Passes", "Red", true, true;
        else
            return "Use the Free Ant Pass Dispenser";
        end;
    end;
end;
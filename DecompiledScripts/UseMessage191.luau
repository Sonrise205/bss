return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        local l_Capacity_0 = require(game.ReplicatedStorage.EggTypes).Get("AntPass").Capacity;
        if v0.Eggs.RoboPass and l_Capacity_0 <= v0.Eggs.RoboPass then
            return "You Already Have " .. l_Capacity_0 .. " or More Robo Passes", "Red", true, true;
        else
            return "Use the Free Robo Pass Dispenser";
        end;
    end;
end;
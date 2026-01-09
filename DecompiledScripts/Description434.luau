return function(v0) --[[ Line: 1 ]] --[[ Name: getDesc ]]
    local l_Value_0 = script.Parent.BrickBuyAmount.Value;
    local v2 = require(script.Parent.Cost)(v0);
    return "Buy " .. l_Value_0 .. " Bricks (Cost: " .. require(game.ReplicatedStorage.NumberCommas)(v2.Amount) .. " Honey)";
end;
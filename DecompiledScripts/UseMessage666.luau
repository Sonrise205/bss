return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "Last year's Snowbear is already complete! But it's starting to melt...", "Red", true, true;
    else
        local v1 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v1 then
            return "Error", nil, nil, false;
        else
            return "Summon a Lvl " .. (v1.Totals.Kills.Snowbear or 0) + 1 .. " Snowbear", nil, nil, false;
        end;
    end;
end;
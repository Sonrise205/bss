local _ = script.Parent;
return function(v1) --[[ Line: 11 ]]
    local v2 = require(game.ServerStorage.PlayerStatManager).GetStats(v1);
    if not v2 then
        return;
    else
        local v3 = require(game.ServerStorage.StatModManager).GetStacksBySource(v1, "Wealth Clock");
        local v4 = require(game.ReplicatedStorage.Events);
        local v5 = {};
        local l_v3_0 = v3;
        if v3 < 5 then
            require(game.ReplicatedStorage.Buffs).Apply("Wealth Clock", v1);
            v3 = v3 + 1;
            table.insert(v5, "\240\159\149\146 The Wealth Clock has powered up... \240\159\149\146");
            table.insert(v5, "It increases honey made from pollen by " .. 1 * v3 .. "%!");
        else
            table.insert(v5, "\240\159\149\146 The Wealth Clock is fully powered! \240\159\149\146");
            table.insert(v5, "It increases honey made from pollen by " .. 5 .. "%!");
        end;
        if v3 < 5 then
            local v7 = 5 - v3;
            local _ = nil;
            table.insert(v5, v7 .. " more " .. (v7 == 1 and "time" or "times") .. ", and it will start printing tickets!");
        elseif v3 == 5 and l_v3_0 < 5 then
            table.insert(v5, "It will now print a ticket every 30 minutes!");
        else
            table.insert(v5, "Every 30 minutes, it prints another ticket.");
        end;
        table.insert(v5, "Remember, it resets when you leave the game.");
        for _, v10 in ipairs(v5) do
            v4.ServerCall("ReceiveAlert", v1, v10, "Gold");
        end;
        script.Parent.Clock.Face.Face.Sound:Play();
        if v3 >= 5 then
            local v11 = {
                Category = "Eggs", 
                Type = "Ticket", 
                Amount = 1, 
                Logged = true, 
                Alert = true
            };
            require(game.ReplicatedStorage.ItemPackages).Give(v11, v2, v1);
        end;
        return;
    end;
end;
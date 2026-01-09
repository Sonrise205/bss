local _ = script.Parent;
return function(v1) --[[ Line: 10 ]]
    local v2 = require(game.ServerStorage.PlayerStatManager).GetStats(v1);
    if not v2 then
        return;
    else
        local v3 = require(game.ServerStorage.StatModManager).GetStacksBySource(v1, "Wealth Clock");
        local v4 = require(game.ReplicatedStorage.Events);
        local v5 = {};
        local _ = v3;
        if v3 < 5 then
            require(game.ReplicatedStorage.Buffs).Apply("Wealth Clock", v1);
            v3 = v3 + 1;
            table.insert(v5, "\240\159\149\146 The Wealth Clock has powered up... \240\159\149\146");
            table.insert(v5, "It increases honey made from pollen by " .. 1 * v3 .. "%.");
            if v3 > 1 then
                table.insert(v5, "It printed " .. v3 .. " Tickets!");
                table.insert(v5, "Come back in 1 hour and it'll print " .. math.min(v3 + 1, 5) .. "!");
            elseif v3 == 1 then
                table.insert(v5, "It printed a Ticket!");
                table.insert(v5, "Come back in 1 hour and it'll print 2!");
            else
                table.insert(v5, "Come back in 1 hour and it'll start printing Tickets!");
            end;
        else
            table.insert(v5, "\240\159\149\146 The Wealth Clock is fully powered! \240\159\149\146");
            table.insert(v5, "It increases honey made from pollen by " .. 5 .. "%");
            table.insert(v5, "It prints " .. 5 .. " Tickets every hour!");
        end;
        local l_v3_1 = v3;
        table.insert(v5, "Remember, it resets when you leave the game.");
        for _, v9 in ipairs(v5) do
            v4.ServerCall("ReceiveAlert", v1, v9, "Gold");
        end;
        script.Parent.Clock.Face.Face.Sound:Play();
        if l_v3_1 > 0 then
            local v10 = {
                Category = "Eggs", 
                Type = "Ticket", 
                Amount = l_v3_1, 
                Logged = true, 
                Alert = true, 
                Source = "Wealth Clock"
            };
            require(game.ReplicatedStorage.ItemPackages).Give(v10, v2, v1);
        end;
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "StickerTokenEvent", 
            Sticker = "Hourglass", 
            Chance = 0.004, 
            Target = v1, 
            Pos = script.Parent.Clock.Face.Face.Position, 
            Zone = "Clover Field", 
            Dur = 20, 
            Source = "Wealth Clock", 
            Msg = "Oh! The Wealth Clock spawned something in the Clover Field."
        });
        return;
    end;
end;
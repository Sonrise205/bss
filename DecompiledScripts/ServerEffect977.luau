return function(v0) --[[ Line: 3 ]]
    local v1 = require(game.ServerStorage.PlayerTools);
    local v2 = v1.GetStat(v0, {
        "Totals", 
        "ToyUses", 
        "Samovar"
    }) or 0;
    local v3 = math.min(60 + v2 * 5, 240) * 60;
    local v4 = require(game.ReplicatedStorage.NectarTypes).GetRandomTypeName();
    local v5 = {};
    local v6 = math.min(3 + v2, 30);
    local v7 = 1;
    local l_v6_0 = v6;
    local v9 = 0;
    if v6 >= 10 then
        l_v6_0 = 10;
        v7 = math.floor(v6 / 10);
        v9 = v6 - v7 * 10;
    end;
    for v10 = 1, l_v6_0 do
        local v11 = nil;
        v11 = if v10 == 1 then v7 + v9 else v7;
        table.insert(v5, {
            Category = "Eggs", 
            Type = "Honeysuckle", 
            Amount = v11, 
            Source = "Samovar", 
            BufferMsg = true
        });
    end;
    local v12 = {
        {
            "Oil", 
            1
        }, 
        {
            "Enzymes", 
            1
        }, 
        {
            "Gumdrops", 
            25
        }, 
        {
            "Glitter", 
            1
        }, 
        {
            "TicketPlanter", 
            1
        }, 
        {
            "Oil", 
            1
        }, 
        {
            "Enzymes", 
            1
        }, 
        {
            "Gumdrops", 
            25
        }, 
        {
            "Glitter", 
            1
        }, 
        {
            "TicketPlanter", 
            1
        }, 
        {
            "Oil", 
            1
        }, 
        {
            "Enzymes", 
            1
        }, 
        {
            "Gumdrops", 
            25
        }, 
        {
            "Glitter", 
            1
        }, 
        {
            "TicketPlanter", 
            1
        }, 
        {
            "Oil", 
            1
        }, 
        {
            "Enzymes", 
            1
        }, 
        {
            "Gumdrops", 
            25
        }, 
        {
            "Glitter", 
            1
        }, 
        {
            "TicketPlanter", 
            1
        }, 
        {
            "Oil", 
            1
        }, 
        {
            "Enzymes", 
            1
        }, 
        {
            "Gumdrops", 
            25
        }, 
        {
            "Glitter", 
            1
        }, 
        {
            "Turpentine", 
            1
        }
    };
    if v2 > 25 then
        v12 = {
            {
                "Oil", 
                1
            }, 
            {
                "Enzymes", 
                1
            }, 
            {
                "Gumdrops", 
                25
            }, 
            {
                "Glitter", 
                1
            }, 
            {
                "TicketPlanter", 
                1
            }
        };
    end;
    local v13 = v12[v2 % #v12 + 1];
    table.insert(v5, math.floor(#v5 * 0.75), {
        Category = "Eggs", 
        Type = v13[1], 
        Amount = v13[2], 
        Source = "Samovar"
    });
    local v14 = nil;
    v14 = v2 == 1 and "1 time" or v2 .. " times";
    if v2 > 0 then
        v1.Alert(v0, "You've used the Samovar " .. v14 .. " before.");
    end;
    v1.Alert(v0, "Each time you use it, the brew gets stronger...");
    spawn(function() --[[ Line: 112 ]]
        -- upvalues: v1 (copy), v0 (copy), v4 (copy), v3 (copy), v5 (copy)
        wait(1.8);
        if not v1.GetStats(v0) then
            return;
        else
            local l_Parent_0 = script.Parent;
            local l_WorldPosition_0 = l_Parent_0.Platform.NectarPos.WorldPosition;
            v1.GiveNectar(v0, v4, v3, l_WorldPosition_0, nil, "Samovar");
            local l_Position_0 = l_Parent_0.Platform.Circle.Position;
            local l_WorldPosition_1 = l_Parent_0.Platform.TokenPos.WorldPosition;
            l_Position_0 = Vector3.new(l_Position_0.X, l_WorldPosition_1.Y, l_Position_0.Z);
            require(game.ServerStorage.LootRing).SpawnSemiCircle(v5, l_Position_0, l_WorldPosition_1, 6.25, {
                v0
            }, false, 30, nil, nil, 0.15);
            return;
        end;
    end);
end;
return function(v0) --[[ Line: 3 ]]
    local v1 = require(game.ServerStorage.PlayerTools);
    local v2 = v1.GetStats(v0);
    if not v2 then
        return;
    else
        local v3 = v1.GetTotalPlaytime(v0, true);
        if not v3 then
            return;
        else
            local v4 = v3 - (v2.SystemTimes.GingerbreadPlaytime or v3);
            local l_Value_0 = script.Parent.PlaytimeCooldown.Value;
            local v6 = v2.Totals.GBCRem or 0;
            local v7 = (v4 + 10) / l_Value_0 + v6;
            local v8 = math.max(math.floor(v7), 1);
            v6 = math.clamp(v7 - v8, 0, 1);
            v2.Totals.GBCRem = v6;
            v2.SystemTimes.GingerbreadPlaytime = v3;
            local v9 = require(game.ReplicatedStorage.NumberCommas);
            spawn(function() --[[ Line: 39 ]]
                -- upvalues: v1 (copy), v0 (copy), v8 (ref), v9 (copy), v2 (copy)
                v1.Alert(v0, "You reach inside the Gingerbread House...");
                wait(1);
                if not v1.IsActive(v0) then
                    return;
                else
                    local v10 = "You found ";
                    v10 = (if v8 > 1 then v10 .. v9(v8) .. " Gingerbread Bears" else v10 .. "a Gingerbread Bear") .. "!";
                    v1.Alert(v0, v10);
                    if not v1.IsActive(v0) then
                        return;
                    else
                        local v11 = require(game.ReplicatedStorage.ItemPackages);
                        local v12 = {
                            Category = "Eggs", 
                            Type = "GingerbreadBear", 
                            Amount = v8
                        };
                        v11.Give(v12, v2, v0);
                        v1.Alert(v0, "(Gingerbread House stores 1 Bear every 2 playtime hours)");
                        return;
                    end;
                end;
            end);
            return;
        end;
    end;
end;
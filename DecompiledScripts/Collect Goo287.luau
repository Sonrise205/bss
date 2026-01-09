local v0 = nil;
v0 = {
    Validate = function(v1) --[[ Line: 6 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(v2) --[[ Line: 12 ]] --[[ Name: UnitName ]]
        if v2.Zone ~= nil then
            return "Goo from the " .. v2.Zone .. "";
        elseif v2.Color ~= nil then
            return "Goo from " .. v2.Color .. " Flowers";
        else
            return "Goo";
        end;
    end, 
    Description = function(v3, v4) --[[ Line: 24 ]] --[[ Name: Description ]]
        local l_Amount_0 = v3.Amount;
        l_Amount_0 = "" .. if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v4);
        l_Amount_0 = require(game.ReplicatedStorage.NumberCommas)(l_Amount_0);
        if v3.Zone ~= nil then
            return "Collect " .. l_Amount_0 .. " Goo from the " .. v3.Zone .. ".";
        elseif v3.Color ~= nil then
            return "Collect " .. l_Amount_0 .. " Goo from " .. v3.Color .. " Flowers.";
        else
            return "Collect " .. l_Amount_0 .. " Goo.";
        end;
    end, 
    GetStat = function(v6, v7) --[[ Line: 50 ]] --[[ Name: GetStat ]]
        local v8 = nil;
        v8 = if v6.Zone ~= nil then v7.Totals.Goo.Zones[v6.Zone] else if v6.Color ~= nil then v7.Totals.Goo.Colors[v6.Color] else v7.Totals.Goo.All;
        if v8 == nil then
            v8 = 0;
        end;
        return v8;
    end, 
    GetServerStat = function(v9) --[[ Line: 63 ]] --[[ Name: GetServerStat ]]
        local v10 = require(game.ServerStorage.PollenTools);
        if v9.Zone ~= nil then
            return v10.GetServerGooTotalByZone(v9.Zone);
        elseif v9.Color then
            return v10.GetServerGooTotalByColor(v9.Color);
        else
            return v10.GetServerGooTotal();
        end;
    end, 
    GetGroupStat = function(v11, v12) --[[ Line: 83 ]] --[[ Name: GetGroupStat ]]
        -- upvalues: v0 (ref)
        local v13 = 0;
        local v14 = require(game.ServerStorage.PlayerTools);
        for _, v16 in ipairs(v12) do
            local v17 = v14.GetStats(v16);
            if v17 then
                v13 = v13 + v0.GetStat(v11, v17);
            end;
        end;
        return v13;
    end, 
    Fulfill = function(v18, v19) --[[ Line: 96 ]] --[[ Name: Fulfill ]]
        local l_Amount_1 = v18.Amount;
        if type(l_Amount_1) ~= "number" then
            l_Amount_1 = l_Amount_1(require(game.ServerStorage.PlayerTools).GetStats(v19));
        end;
        local v21 = {
            Category = "Pollen", 
            Amount = l_Amount_1, 
            Goo = l_Amount_1
        };
        if v18.Zone then
            v21.Zone = v18.Zone;
        end;
        if v18.Color then
            v21.Color = v18.Color;
        end;
        local v22 = require(game.ServerStorage.PlayerStatManager).GetStats(v19);
        require(game.ReplicatedStorage.ItemPackages).Give(v21, v22, v19);
    end
};
return v0;
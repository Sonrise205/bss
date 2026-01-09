local v0 = nil;
v0 = {
    Validate = function(v1) --[[ Line: 97 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(v2) --[[ Line: 103 ]] --[[ Name: UnitName ]]
        if v2.Zone ~= nil then
            return v2.Zone .. " Pollen";
        elseif v2.Color ~= nil then
            return v2.Color .. " Pollen";
        else
            return "Pollen";
        end;
    end, 
    Description = function(v3, v4) --[[ Line: 4 ]] --[[ Name: paramsToDescription ]]
        local v5 = v3.Desc or v3.Description;
        if type(v5) == "string" then
            return v5;
        else
            local l_Amount_0 = v3.Amount;
            l_Amount_0 = if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v4);
            l_Amount_0 = require(game.ReplicatedStorage.NumberCommas)(l_Amount_0);
            if v3.Zone ~= nil then
                local v7 = "Collect " .. l_Amount_0;
                if v3.Color ~= nil then
                    v7 = v7 .. " " .. v3.Color;
                end;
                return v7 .. " Pollen from the " .. v3.Zone .. ".";
            elseif v3.Color ~= nil then
                return "Collect " .. l_Amount_0 .. " " .. v3.Color .. " Pollen.";
            elseif v3.Tag then
                return "Collect " .. l_Amount_0 .. " Pollen with " .. (v3.Tag == "Sticker-Seeker" and "the Sticker-Seeker" or v3.Tag) .. ".";
            elseif v3.Tags then
                return v3.Description or v3.Desc or "error";
            else
                return "Collect " .. l_Amount_0 .. " Pollen.";
            end;
        end;
    end, 
    GetStat = function(v8, v9) --[[ Line: 119 ]] --[[ Name: GetStat ]]
        local v10 = require(game.ReplicatedStorage.StatTools);
        local v11 = v10.GetRawPollenTotal(v9, v8);
        if not v8.Challenge then
            v11 = v11 - v10.GetPollenTotal(v9, v8, true);
        end;
        return v11;
    end, 
    GetServerStat = function(v12) --[[ Line: 167 ]] --[[ Name: GetServerStat ]]
        local v13 = require(game.ServerStorage.PollenTools);
        if v12.Zone ~= nil then
            return v13.GetServerPollenTotalByZone(v12.Zone);
        elseif v12.Color then
            return v13.GetServerPollenTotalByColor(v12.Color);
        else
            return v13.GetServerPollenTotal();
        end;
    end, 
    GetGroupStat = function(v14, v15) --[[ Line: 186 ]] --[[ Name: GetGroupStat ]]
        -- upvalues: v0 (ref)
        local v16 = 0;
        local v17 = require(game.ServerStorage.PlayerTools);
        for _, v19 in ipairs(v15) do
            local v20 = v17.GetStats(v19);
            if v20 then
                v16 = v16 + v0.GetStat(v14, v20);
            end;
        end;
        return v16;
    end, 
    Fulfill = function(v21, v22) --[[ Line: 202 ]] --[[ Name: Fulfill ]]
        local l_Amount_1 = v21.Amount;
        if type(l_Amount_1) ~= "number" then
            l_Amount_1 = l_Amount_1(require(game.ServerStorage.PlayerTools).GetStats(v22));
        end;
        local v24 = {
            Category = "Pollen", 
            Amount = l_Amount_1
        };
        if v21.Zone then
            v24.Zone = v21.Zone;
        end;
        if v21.Color then
            v24.Color = v21.Color;
        end;
        if v21.Tag then
            v24.Tag = v21.Tag;
        end;
        local v25 = require(game.ServerStorage.PlayerStatManager).GetStats(v22);
        require(game.ReplicatedStorage.ItemPackages).Give(v24, v25, v22);
    end
};
return v0;
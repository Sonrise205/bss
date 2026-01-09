local v0 = require(game.ReplicatedStorage.EggTypes);
local v1 = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 10 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for have item task";
        else
            return true;
        end;
    end, 
    UnitName = function(v3) --[[ Line: 20 ]] --[[ Name: UnitName ]]
        -- upvalues: v0 (copy)
        return v0.Get(v3.Item).PluralDisplayName;
    end, 
    Description = function(v4, v5) --[[ Line: 28 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy), v1 (copy)
        if v4.DescriptionOverride then
            return v4.DescriptionOverride;
        else
            local l_Amount_0 = v4.Amount;
            if type(l_Amount_0) == "function" then
                l_Amount_0 = l_Amount_0(v5);
            end;
            local _ = v0.Get(v4.Item);
            local v8 = nil;
            v8 = l_Amount_0 == 1 and "Collect 1 " or "Collect " .. v1(l_Amount_0) .. " ";
            if v4.Item or v4.EggType then
                local v9 = v0.Get(v4.Item);
                v8 = if l_Amount_0 == 1 then v8 .. v9.DisplayName else v8 .. v9.PluralDisplayName;
            else
                v8 = v8 .. "Items";
            end;
            if v4.Source then
                local v10 = v4.VisibleSource or v4.Source;
                if type(v10) == "table" then
                    v10 = v10[1];
                end;
                v8 = v8 .. " from " .. v10;
            end;
            return v8 .. ".";
        end;
    end, 
    GetStat = function(v11, v12, _) --[[ Line: 79 ]] --[[ Name: GetStat ]]
        local v14 = v11.Item or v11.EggType;
        local v15 = v11.Source or v11.Src;
        local l_Totals_0 = v12.Totals;
        local v17 = 0;
        if v15 then
            l_Totals_0 = l_Totals_0.EggsBySource;
            if v14 then
                l_Totals_0 = l_Totals_0[v14];
                if l_Totals_0 then
                    local v18 = nil;
                    v18 = if type(v15) == "table" then v15 else {
                        v15
                    };
                    v17 = 0;
                    for _, v20 in ipairs(v18) do
                        v17 = v17 + (l_Totals_0[v20] or 0);
                    end;
                    return v17;
                end;
            else
                local v21 = nil;
                v21 = if type(v15) == "table" then v15 else {
                    v15
                };
                v17 = 0;
                for _, v23 in ipairs(v21) do
                    if v23 ~= "Blender Refund" then
                        for _, v25 in pairs(l_Totals_0) do
                            if v25[v23] then
                                v17 = v17 + v25[v23];
                            end;
                        end;
                    end;
                end;
                return v17;
            end;
        else
            v17 = l_Totals_0.EggsReceived[v14] or 0;
            if v12.Totals.EggsBySource then
                local v26 = v12.Totals.EggsBySource[v14];
                if v26 and v26["Blender Refund"] then
                    v17 = v17 - v26["Blender Refund"];
                end;
            end;
        end;
        return v17;
    end, 
    Fulfill = function(v27, v28) --[[ Line: 154 ]] --[[ Name: Fulfill ]]
        local v29 = require(game.ServerStorage.PlayerStatManager).GetStats(v28);
        if not v29 then
            return;
        else
            local v30 = v27.Item or v27.EggType;
            local v31 = v27.Source or v27.Src;
            local l_Totals_1 = v29.Totals;
            if v31 then
                local l_EggsBySource_0 = l_Totals_1.EggsBySource;
                local v34 = l_EggsBySource_0[v30];
                if not v34 then
                    v34 = {};
                    l_EggsBySource_0[v30] = v34;
                end;
                if type(v31) == "table" then
                    v31 = v31[1];
                end;
                v34[v31] = (v34[v31] or 0) + v27.Amount;
            else
                local l_EggsReceived_0 = l_Totals_1.EggsReceived;
                l_EggsReceived_0[v30] = (l_EggsReceived_0[v30] or 0) + v27.Amount;
            end;
            require(game.ServerStorage.PlayerTools).CacheReset(v28);
            return;
        end;
    end
};
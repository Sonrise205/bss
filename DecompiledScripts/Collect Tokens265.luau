local _ = require(game.ReplicatedStorage.MonsterTypes);
local v1 = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 8 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for token collection task";
        else
            return true;
        end;
    end, 
    UnitName = function(v3) --[[ Line: 17 ]] --[[ Name: UnitName ]]
        local _ = nil;
        return (if v3.Tag then v3.Tag else "") .. " Tokens";
    end, 
    Description = function(v5, v6) --[[ Line: 31 ]] --[[ Name: Description ]]
        -- upvalues: v1 (copy)
        if v5.Description and type(v5.Description) == "string" then
            return v5.Description;
        else
            local l_Amount_0 = v5.Amount;
            if type(l_Amount_0) ~= "number" then
                l_Amount_0 = l_Amount_0(v6);
            end;
            local v8 = "Collect " .. v1(l_Amount_0);
            if v5.DisplayAsFrom then
                v8 = v8 .. " Token";
                if l_Amount_0 > 1 then
                    v8 = v8 .. "s";
                end;
                local l_DisplayAsFrom_0 = v5.DisplayAsFrom;
                if type(l_DisplayAsFrom_0) == "boolean" then
                    if v5.Tag then
                        l_DisplayAsFrom_0 = v5.Tag;
                    elseif v5.Tags then
                        l_DisplayAsFrom_0 = v5.Tags[1];
                    end;
                end;
                v8 = v8 .. " from " .. l_DisplayAsFrom_0;
            else
                if v5.Tag then
                    v8 = v8 .. " " .. v5.Tag;
                end;
                v8 = v8 .. " Token";
                if l_Amount_0 > 1 then
                    v8 = v8 .. "s";
                end;
            end;
            return v8 .. ".";
        end;
    end, 
    GetStat = function(v10, v11) --[[ Line: 85 ]] --[[ Name: GetStat ]]
        local l_Collectibles_0 = v11.Totals.Collectibles;
        if not l_Collectibles_0 then
            return 0;
        else
            local v13 = nil;
            if v10.Tag then
                return l_Collectibles_0[v10.Tag] or 0;
            elseif v10.Tags then
                v13 = 0;
                for _, v15 in ipairs(v10.Tags) do
                    v13 = v13 + (l_Collectibles_0[v15] or 0);
                end;
                return v13;
            else
                return l_Collectibles_0.All or 0;
            end;
        end;
    end, 
    Fulfill = function(v16, v17) --[[ Line: 118 ]] --[[ Name: Fulfill ]]
        local v18 = require(game.ServerStorage.PlayerStatManager).GetStats(v17);
        if not v18 then
            return;
        else
            local l_Collectibles_1 = v18.Totals.Collectibles;
            local v20 = {};
            if not l_Collectibles_1 then
                l_Collectibles_1 = {};
                v18.Totals.Collectibles = l_Collectibles_1;
            end;
            local v21 = l_Collectibles_1.All or 0;
            local l_Amount_1 = v16.Amount;
            if type(l_Amount_1) ~= "number" then
                l_Amount_1 = l_Amount_1(v18);
            end;
            v21 = v21 + l_Amount_1;
            l_Collectibles_1.All = v21;
            v20.All = v21;
            local v23 = v16.Tag or v16.Tags and v16.Tags[1];
            if v23 then
                local v24 = (l_Collectibles_1[v23] or 0) + l_Amount_1;
                l_Collectibles_1[v23] = v24;
                v20[v23] = v24;
            end;
            require(game.ReplicatedStorage.Events).ServerCall("ServerAbilityTokenEvent", v17, v20);
            return;
        end;
    end
};
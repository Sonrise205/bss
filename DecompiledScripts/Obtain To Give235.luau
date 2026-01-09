local _ = require(game.ReplicatedStorage.EggTypes);
local _ = require(game.ReplicatedStorage.NumberCommas);
local function v11(v2, v3) --[[ Line: 6 ]] --[[ Name: _resolvePack ]]
    local v4 = v2.Pack or v2.Item;
    local v5 = {
        Category = v4.Category or "Eggs"
    };
    local v6 = 1;
    if v4.Type then
        if type(v4.Type) ~= "table" then
            v5.Type = v4.Type;
        else
            if not v3 then
                warn("error params", v2, "stats", v3);
                error("trying to respolve variable sticker WITHOUT player file");
            end;
            local l_Type_0 = v4.Type;
            local v8 = if v3 then v3.UserId or 0 else 0;
            local _ = v8;
            v6 = math.floor((v8 % (string.len(l_Type_0[1]) + 10000000) + math.floor(v8 / (#l_Type_0 + 700000))) % #l_Type_0 + 1);
            v5.Type = l_Type_0[v6];
        end;
    end;
    local v10 = v4.Amount or 1;
    if type(v10) == "function" then
        v10 = v10(v3, v2);
    elseif type(v10) == "table" then
        v10 = if v6 then v10[v6] else v10[1];
    end;
    v5.Amount = v10;
    return v5;
end;
return {
    Validate = function(v12) --[[ Line: 70 ]] --[[ Name: Validate ]]
        if not v12.Pack and not v12.Item then
            return false;
        else
            return true;
        end;
    end, 
    UnitName = function(v13, v14) --[[ Line: 81 ]] --[[ Name: UnitName ]]
        -- upvalues: v11 (copy)
        local v15 = v11(v13, v14);
        return require(game.ReplicatedStorage.ItemPackages).Title(v15, true);
    end, 
    Description = function(v16, v17) --[[ Line: 87 ]] --[[ Name: Description ]]
        -- upvalues: v11 (copy)
        if v16.DescriptionOverride then
            return v16.DescriptionOverride;
        else
            local v18 = v11(v16, v17);
            local v19 = "Obtain " .. require(game.ReplicatedStorage.ItemPackages).NumericDescription(v18);
            if v16.NPC then
                return v19 .. " to give to " .. v16.NPC .. ".";
            else
                return v19 .. " to turn in.";
            end;
        end;
    end, 
    GetGoal = function(v20, v21) --[[ Line: 119 ]] --[[ Name: GetGoal ]]
        -- upvalues: v11 (copy)
        return v11(v20, v21).Amount;
    end, 
    GetStat = function(v22, v23, v24) --[[ Line: 125 ]] --[[ Name: GetStat ]]
        -- upvalues: v11 (copy)
        if v24 then
            return 0;
        else
            local v25 = v11(v22, v23);
            if v25.Category == "Eggs" then
                return v23.Eggs[v25.Type] or 0;
            elseif v25.Category == "Sticker" then
                local v26 = require(game.ReplicatedStorage.Stickers).GetTakablesOfType(v23, v25.Type, v25.Amount);
                if not v26 then
                    return 0;
                else
                    return #v26;
                end;
            else
                return 0;
            end;
        end;
    end, 
    OnComplete = function(v27, v28) --[[ Line: 172 ]] --[[ Name: OnComplete ]]
        -- upvalues: v11 (copy)
        local v29 = require(game.ServerStorage.PlayerTools);
        local v30 = v29.GetStats(v28);
        if not v30 then
            return false;
        else
            local v31 = v11(v27, v30);
            v31.Alert = true;
            v31.Logged = true;
            return (v29.TakeItem(v28, v31));
        end;
    end, 
    Fulfill = function(v32, v33) --[[ Line: 194 ]] --[[ Name: Fulfill ]]
        -- upvalues: v11 (copy)
        local v34 = require(game.ServerStorage.PlayerStatManager).GetStats(v33);
        if not v34 then
            return;
        else
            local v35 = v11(v32, v34);
            require(game.ServerStorage.PlayerTools).GiveItem(v33, v35);
            return;
        end;
    end
};
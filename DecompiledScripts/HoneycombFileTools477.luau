local v0 = {
    NEIGHBOR_COORDS = {
        {
            0, 
            -1
        }, 
        {
            -1, 
            0
        }, 
        {
            1, 
            0
        }, 
        {
            1, 
            -1
        }, 
        {
            -1, 
            -1
        }, 
        {
            0, 
            1
        }
    }
};
local _ = require(game.ReplicatedStorage.HCCellTypes);
v0.Count = function(v2, v3) --[[ Line: 18 ]] --[[ Name: Count ]]
    if not v2 then
        return 0;
    else
        if not v3 then
            v3 = {};
        end;
        local v4 = require(game.ReplicatedStorage.BeeTypes);
        local l_BeeType_0 = v3.BeeType;
        local l_Color_0 = v3.Color;
        local l_Level_0 = v3.Level;
        local l_Rarity_0 = v3.Rarity;
        local v9 = v3.Gifted == true;
        local v10 = require(game.ReplicatedStorage.BeeStats);
        local v11 = nil;
        v11 = function(v12) --[[ Line: 37 ]]
            -- upvalues: l_BeeType_0 (copy), l_Color_0 (copy), v4 (copy), l_Level_0 (copy), l_Rarity_0 (copy), v9 (copy), v10 (copy)
            if v12.Type == nil then
                return 0;
            elseif l_BeeType_0 and v12.Type ~= l_BeeType_0 then
                return 0;
            elseif l_Color_0 and v4:GetStat(v12.Type, "ColorType") ~= l_Color_0 then
                return 0;
            elseif l_Level_0 and v12.Lvl < l_Level_0 then
                return 0;
            elseif l_Rarity_0 and v4:GetStat(v12.Type, "Rarity") ~= l_Rarity_0 then
                return 0;
            elseif v9 and not v10.HasTrait(v12, "Gifted") then
                return 0;
            else
                return 1;
            end;
        end;
        local v13 = 0;
        for _, v15 in pairs(v2) do
            for _, v17 in pairs(v15) do
                v13 = v13 + v11(v17);
            end;
        end;
        return v13;
    end;
end;
v0.CountActiveTypesOfColor = function(v18, v19, v20) --[[ Line: 61 ]] --[[ Name: CountActiveTypesOfColor ]]
    -- upvalues: v0 (copy)
    if not v18 then
        return 0;
    else
        local v21 = require(game.ReplicatedStorage.BeeTypes);
        local v22 = nil;
        local v23 = {};
        local v24 = nil;
        if v20 then
            v24 = v0.GetGiftedMap(v18);
        end;
        v22 = function(v25) --[[ Line: 78 ]]
            -- upvalues: v20 (copy), v24 (ref), v19 (copy), v21 (copy), v23 (copy)
            if v25.Type == nil then
                return 0;
            elseif v20 and not v24[v25.Type] then
                return 0;
            else
                if v19 then
                    if v19 == "Colorless" then
                        if v21:GetStat(v25.Type, "ColorType") ~= "None" then
                            return 0;
                        end;
                    elseif v21:GetStat(v25.Type, "ColorType") ~= v19 then
                        return 0;
                    end;
                end;
                if v23[v25.Type] then
                    return 0;
                else
                    v23[v25.Type] = true;
                    return 1;
                end;
            end;
        end;
        local v26 = 0;
        for _, v28 in pairs(v18) do
            for _, v30 in pairs(v28) do
                v26 = v26 + v22(v30);
            end;
        end;
        return v26;
    end;
end;
v0.CountType = function(v31, v32) --[[ Line: 122 ]] --[[ Name: CountType ]]
    -- upvalues: v0 (copy)
    return v0.Count(v31, {
        BeeType = v32
    });
end;
v0.GetAverageBeeLevel = function(v33) --[[ Line: 128 ]] --[[ Name: GetAverageBeeLevel ]]
    local v34 = 0;
    local v35 = 0;
    for _, v37 in pairs(v33) do
        for _, v39 in pairs(v37) do
            v34 = v34 + 1;
            v35 = v35 + v39.Lvl;
        end;
    end;
    return v35 / v34, v34;
end;
v0.GetBeeFile = function(v40, v41, v42) --[[ Line: 148 ]] --[[ Name: GetBeeFile ]]
    if not v41 or not v42 then
        return nil;
    elseif not v40 then
        return nil;
    else
        local v43 = v40["x" .. v41];
        if not v43 then
            return nil;
        else
            return v43["y" .. v42];
        end;
    end;
end;
v0.GetBeeFileOfType = function(v44, v45) --[[ Line: 159 ]] --[[ Name: GetBeeFileOfType ]]
    local _ = require(game.ReplicatedStorage.BeeStats);
    local v47 = nil;
    for _, v49 in pairs(v44) do
        for _, v51 in pairs(v49) do
            if v51.Type == v45 then
                v47 = v51;
                break;
            end;
        end;
    end;
    return v47;
end;
v0.GetGiftedMap = function(v52, v53) --[[ Line: 180 ]] --[[ Name: GetGiftedMap ]]
    if not v52 then
        return nil;
    else
        local v54 = require(game.ReplicatedStorage.HoneycombTools);
        local _ = v54.GetSizeX();
        local _ = v54.GetSizeY();
        local v57 = {};
        local v58 = require(game.ReplicatedStorage.BeeStats);
        for _, v60 in pairs(v52) do
            for _, v62 in pairs(v60) do
                if not v57[v62.Type] and v58.HasTrait(v62, "Gifted") then
                    local v63 = true;
                    if v53 then
                        local v64 = require(game.ServerStorage.BeeManager):BeeByFile(v62);
                        if not v64 or v64.DisableCounter > 0 then
                            v63 = nil;
                        end;
                    end;
                    v57[v62.Type] = v63;
                end;
            end;
        end;
        return v57;
    end;
end;
v0.CountUniqueGifteds = function(v65) --[[ Line: 232 ]] --[[ Name: CountUniqueGifteds ]]
    -- upvalues: v0 (copy)
    local v66 = v0.GetGiftedMap(v65);
    if not v66 then
        return 0;
    else
        local v67 = 0;
        for _, _ in pairs(v66) do
            v67 = v67 + 1;
        end;
        return v67;
    end;
end;
v0.HasGiftedType = function(v70, v71) --[[ Line: 252 ]] --[[ Name: HasGiftedType ]]
    if not v70 then
        return false;
    else
        local v72 = require(game.ReplicatedStorage.BeeStats);
        for _, v74 in pairs(v70) do
            for _, v76 in pairs(v74) do
                if v76.Type == v71 and v72.HasTrait(v76, "Gifted") then
                    return true;
                end;
            end;
        end;
        return false;
    end;
end;
v0.ForEachBee = function(v77, v78) --[[ Line: 273 ]] --[[ Name: ForEachBee ]]
    if not v77 then
        return false;
    else
        local _ = require(game.ReplicatedStorage.BeeStats);
        for _, v81 in pairs(v77) do
            for _, v83 in pairs(v81) do
                if v83 then
                    v78(v83);
                end;
            end;
        end;
        return false;
    end;
end;
return v0;
local _ = require(game.ReplicatedStorage.MonsterTypes);
local _ = {
    Werewolf = "Werewolves", 
    Mantis = "Mantises"
};
local _ = nil;
return {
    Validate = function(v3) --[[ Line: 14 ]] --[[ Name: Validate ]]
        if not v3.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 29 ]] --[[ Name: UnitName ]]
        return "Puffshrooms";
    end, 
    Description = function(v5, v6) --[[ Line: 35 ]] --[[ Name: Description ]]
        local l_Zone_0 = v5.Zone;
        local l_Rarity_0 = v5.Rarity;
        local l_Level_0 = v5.Level;
        local v10 = "Pop ";
        local l_Amount_0 = v5.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v6);
        end;
        v10 = v10 .. require(game.ReplicatedStorage.NumberCommas)(l_Amount_0) .. " ";
        if l_Level_0 ~= nil then
            v10 = v10 .. "Level " .. tostring(l_Level_0) .. "+ ";
        end;
        if l_Rarity_0 then
            v10 = v10 .. l_Rarity_0 .. " ";
        end;
        v10 = v10 .. "Puffshroom";
        if l_Amount_0 > 1 then
            v10 = v10 .. "s";
        end;
        if l_Zone_0 ~= nil then
            v10 = v10 .. " in the " .. l_Zone_0;
        end;
        return v10 .. ".";
    end, 
    GetStat = function(v12, v13) --[[ Line: 127 ]] --[[ Name: GetStat ]]
        local v14 = require(game.ReplicatedStorage.StatTools);
        local l_Zone_1 = v12.Zone;
        local l_Rarity_1 = v12.Rarity;
        local l_Level_1 = v12.Level;
        if l_Zone_1 then
            return v14.GetShroomZoneCount(v13, l_Zone_1, l_Rarity_1);
        elseif l_Rarity_1 then
            return (v14.GetShroomRarityCount(v13, l_Rarity_1));
        elseif l_Level_1 then
            return v14.GetShroomLevelCount(v13, l_Level_1);
        else
            return (v14.GetTotalShroomCount(v13));
        end;
    end, 
    GetServerStat = function(_) --[[ Line: 160 ]] --[[ Name: GetServerStat ]]

    end, 
    GetGroupStat = function(_, _) --[[ Line: 170 ]] --[[ Name: GetGroupStat ]]

    end, 
    Fulfill = function(v21, v22) --[[ Line: 177 ]] --[[ Name: Fulfill ]]
        local v23 = require(game.ServerStorage.PlayerTools).GetStats(v22);
        if not v23 then
            return;
        else
            local v24 = require(game.ReplicatedStorage.StatTools);
            local l_Zone_2 = v21.Zone;
            local l_Rarity_2 = v21.Rarity;
            local l_Level_2 = v21.Level;
            v24.IncrementShroomTotal(v23, l_Level_2, l_Rarity_2, l_Zone_2, v21.Amount);
            require(game.ServerStorage.PlayerTools).CacheReset(v22);
            return;
        end;
    end
};
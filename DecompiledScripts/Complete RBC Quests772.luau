local _ = require(game.ReplicatedStorage.MonsterTypes);
local _ = {};
local _ = nil;
return {
    Validate = function(_) --[[ Line: 12 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 17 ]] --[[ Name: UnitName ]]
        return "Quests";
    end, 
    Description = function(v5, v6) --[[ Line: 21 ]] --[[ Name: Description ]]
        local l_Tag_0 = v5.Tag;
        local l_Amount_0 = v5.Amount;
        if type(l_Amount_0) == "function" then
            l_Amount_0 = l_Amount_0(v6);
        end;
        return "Complete " .. tostring(l_Amount_0) .. " \"" .. l_Tag_0 .. "\" Quests in Robo Bear's Challenge.";
    end, 
    GetStat = function(v9, v10, _) --[[ Line: 36 ]] --[[ Name: GetStat ]]
        local l_RBC_0 = v10.Totals.RBC;
        if not l_RBC_0 then
            return 0;
        else
            l_RBC_0 = l_RBC_0.QuestCompletions;
            if not l_RBC_0 then
                return 0;
            else
                return l_RBC_0[v9.Tag] or 0;
            end;
        end;
    end, 
    Fulfill = function(v13, v14) --[[ Line: 57 ]] --[[ Name: Fulfill ]]
        local v15 = require(game.ServerStorage.PlayerTools);
        local v16 = v15.GetStats(v14);
        if not v16 then
            return;
        else
            local l_RBC_1 = v16.Totals.RBC;
            if not l_RBC_1 then
                l_RBC_1 = {};
                v16.Totals.RBC = l_RBC_1;
            end;
            l_RBC_1 = l_RBC_1.QuestCompletions;
            if not l_RBC_1 then
                l_RBC_1 = {};
                v16.Totals.RBC.QuestCompletions = l_RBC_1;
            end;
            local l_Amount_1 = v13.Amount;
            if type(l_Amount_1) == "function" then
                l_Amount_1 = l_Amount_1(v16);
            end;
            l_RBC_1[v13.Tag] = (l_RBC_1[v13.Tag] or 0) + (l_Amount_1 or 1);
            v15.CacheResetStat(v14, {
                "Totals", 
                "RBC"
            }, {
                UpdateQuestMenu = true
            });
            return;
        end;
    end
};
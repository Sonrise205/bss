local _ = require(game.ReplicatedStorage.MonsterTypes);
local _ = {};
local _ = nil;
return {
    Validate = function(_) --[[ Line: 12 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 17 ]] --[[ Name: UnitName ]]
        return "Bees";
    end, 
    Description = function(v5, v6) --[[ Line: 21 ]] --[[ Name: Description ]]
        local l_Amount_0 = v5.Amount;
        if type(l_Amount_0) == "function" then
            l_Amount_0 = l_Amount_0(v6);
        end;
        if l_Amount_0 == 1 then
            return "Choose a " .. v5.Rarity .. " Bee in Robo Bear's Challenge.";
        else
            return "Choose " .. tostring(l_Amount_0) .. " " .. v5.Rarity .. " Bees in Robo Bear's Challenge.";
        end;
    end, 
    GetStat = function(v8, v9, _) --[[ Line: 48 ]] --[[ Name: GetStat ]]
        local l_RBC_0 = v9.Totals.RBC;
        if not l_RBC_0 then
            return 0;
        else
            l_RBC_0 = l_RBC_0.BeeRaritiesChosen;
            if not l_RBC_0 then
                return 0;
            else
                return l_RBC_0[v8.Rarity] or 0;
            end;
        end;
    end, 
    Fulfill = function(v12, v13) --[[ Line: 71 ]] --[[ Name: Fulfill ]]
        local v14 = require(game.ServerStorage.PlayerTools);
        local v15 = v14.GetStats(v13);
        if not v15 then
            return;
        else
            local l_RBC_1 = v15.Totals.RBC;
            if not l_RBC_1 then
                l_RBC_1 = {};
                v15.Totals.RBC = l_RBC_1;
            end;
            l_RBC_1 = l_RBC_1.BeeRaritiesChosen;
            if not l_RBC_1 then
                l_RBC_1 = {};
                v15.Totals.RBC.BeeRaritiesChosen = l_RBC_1;
            end;
            local l_Amount_1 = v12.Amount;
            if type(l_Amount_1) == "function" then
                l_Amount_1 = l_Amount_1(v15);
            end;
            l_RBC_1[v12.Rarity] = (l_RBC_1[v12.Rarity] or 0) + (l_Amount_1 or 1);
            v14.CacheResetStat(v13, {
                "Totals", 
                "RBC"
            }, {
                UpdateQuestMenu = true
            });
            return;
        end;
    end
};
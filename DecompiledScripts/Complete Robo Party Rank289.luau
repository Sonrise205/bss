local _ = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v1) --[[ Line: 11 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "no lvl specified for task Complete Robo Party Rank";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 20 ]] --[[ Name: UnitName ]]
        return "Snowbear Level";
    end, 
    Description = function(v3, v4) --[[ Line: 26 ]] --[[ Name: Description ]]
        local l_Amount_0 = v3.Amount;
        return "Complete Rank " .. (if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v4)) .. " of your Robo Party Cake.";
    end, 
    GetStat = function(_, v7, v8) --[[ Line: 40 ]] --[[ Name: GetStat ]]
        if v8 then
            return 0;
        elseif not v7.MiscInfo.RoboInvasions then
            return 0;
        else
            local l_RoboPartyInvasion_0 = v7.MiscInfo.RoboInvasions.RoboPartyInvasion;
            if not l_RoboPartyInvasion_0 then
                return 0;
            else
                return l_RoboPartyInvasion_0.MaxRank or 0;
            end;
        end;
    end, 
    Fulfill = function(v10, v11) --[[ Line: 55 ]] --[[ Name: Fulfill ]]
        local v12 = require(game.ServerStorage.PlayerTools);
        local v13 = v12.GetStats(v11);
        if not v13 then
            return;
        else
            if not v13.MiscInfo.RoboInvasions then
                v13.MiscInfo.RoboInvasions = {};
            end;
            local v14 = v13.MiscInfo.RoboInvasions.RoboPartyInvasion or {
                Rank = 1, 
                MaxRank = 0
            };
            v14.MaxRank = math.max(v14.MaxRank, v10.Amount);
            v12.CacheReset(v11);
            return;
        end;
    end
};
local _ = require(game.ReplicatedStorage.EggTypes);
local _ = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(_) --[[ Line: 8 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 18 ]] --[[ Name: UnitName ]]
        return "Items";
    end, 
    Description = function(v4, _) --[[ Line: 26 ]] --[[ Name: Description ]]
        local v6 = v4.Amount or 1;
        if v6 == 1 then
            return "Purchase 1 Offer from Bee Bear's Catalog.";
        else
            return "Purchase " .. v6 .. " Offers from Bee Bear's Catalog.";
        end;
    end, 
    GetStat = function(_, v8, v9) --[[ Line: 38 ]] --[[ Name: GetStat ]]
        if v9 then
            return 0;
        else
            local v10 = require(game.ReplicatedStorage.BundleTypes);
            local l_XMAS_SORTED_LIST_25_0 = v10.XMAS_SORTED_LIST_25;
            if not v10.PlayerStatsCounts(v8) then
                return 0;
            else
                local v12 = 0;
                for _, v14 in ipairs(l_XMAS_SORTED_LIST_25_0) do
                    local v15 = v10.Get(v14);
                    if not v15 then
                        error("no bundle named " .. v14);
                    end;
                    local v16 = v15:PlayerStatsToCount(v8);
                    if v16 and v16 > 0 then
                        v12 = v12 + 1;
                    end;
                end;
                return v12;
            end;
        end;
    end, 
    Fulfill = function(_, _) --[[ Line: 101 ]] --[[ Name: Fulfill ]]
        print("fulfill not implemented for Puchase Bee Bear's Catalog Items");
    end
};
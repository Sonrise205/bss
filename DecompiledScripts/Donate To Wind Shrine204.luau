local v0 = require(game.ReplicatedStorage.EggTypes);
local v1 = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 10 ]] --[[ Name: Validate ]]
        -- upvalues: v0 (copy)
        if not v2.Item then
            return false, "no items specified for donate to wind shrine task";
        elseif not v0.Exists(v2.Item) then
            return false, "invalid item " .. v2.Item .. " specified for donate to wind shrine task";
        else
            return true;
        end;
    end, 
    UnitName = function(v3) --[[ Line: 21 ]] --[[ Name: UnitName ]]
        -- upvalues: v0 (copy)
        return v0.Get(v3.Item).PluralDisplayName;
    end, 
    Description = function(v4, v5) --[[ Line: 29 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy), v1 (copy)
        local _ = v0.Get(v4.Item);
        local v7 = v4.Amount or 0;
        if type(v7) == "function" then
            v7 = v7(v5);
        end;
        local v8 = v0.Get(v4.Item);
        local _ = nil;
        return (if v7 == 1 then "Donate 1 " .. v8.DisplayName else "Donate " .. v1("" .. v7) .. " " .. v8.PluralDisplayName) .. " to the Wind Shrine";
    end, 
    GetStat = function(v10, v11, _) --[[ Line: 57 ]] --[[ Name: GetStat ]]
        if not v11.WindShrine then
            return 0;
        else
            return v11.WindShrine.Donations[v10.Item] or 0;
        end;
    end, 
    Fulfill = function(v13, v14) --[[ Line: 73 ]] --[[ Name: Fulfill ]]
        local v15 = v13.Amount or 0;
        if type(v15) == "function" then
            v15 = v15(require(game.ServerStorage.PlayerTools).GetStats(v14));
        end;
        local v16 = require(game.ServerStorage.WindShrine).MakePlayerInfoReader(v14);
        v16:SetDonationCount(v13.Item, v16:GetDonationCount(v13.Item) + v15);
    end
};
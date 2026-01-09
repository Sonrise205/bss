return {
    Description = function(_) --[[ Line: 8 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, v2) --[[ Line: 13 ]] --[[ Name: Check ]]
        local v3 = require(game.ServerStorage.WindShrine).MakePlayerInfoReader(nil, v2);
        if not v3 then
            return false;
        else
            local v4 = true;
            for v5, v6 in pairs(v1.Items) do
                if v3:GetDonationCount(v5) < v6 then
                    return false;
                end;
            end;
            return v4;
        end;
    end
};
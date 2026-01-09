local _ = require(game.ReplicatedStorage.TimeString);
return {
    Validate = function(v1) --[[ Line: 7 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 13 ]] --[[ Name: UnitName ]]
        return "Stickers in Stack";
    end, 
    Description = function(v3) --[[ Line: 19 ]] --[[ Name: Description ]]
        local _ = v3.Amount;
        return "Add " .. tostring(v3.Amount) .. " Stickers to the Sticker Stack.";
    end, 
    GetStat = function(_, v6, v7) --[[ Line: 25 ]] --[[ Name: GetStat ]]
        if v7 then
            return 0;
        else
            return #require(game.ReplicatedStorage.StickerStack).GetStackData(v6).IDs;
        end;
    end, 
    Fulfill = function(_, _) --[[ Line: 40 ]] --[[ Name: Fulfill ]]

    end
};
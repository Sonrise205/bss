return function(v0) --[[ Line: 2 ]]
    local v1 = require(game.ServerStorage.PlayerTools).GetStats(v0);
    if not v1 then
        return;
    else
        local v2 = require(game.ReplicatedStorage.StickerSeeker).ResolveQuestState(v1);
        if v2 == "No Sticker-Seeker Equipped" then
            return;
        else
            local v3 = require(game.ServerStorage.QuestManager);
            if v2 == "No Quest" then
                v3.GiveQuestFromPool(v0, "Sticker-Seeker");
                return;
            elseif v2 == "Quest Complete" then
                v3.CompleteQuestFromPool(v0, "Sticker-Seeker");
                return;
            elseif v2 == "Quest Unfinished" then
                return;
            else
                return;
            end;
        end;
    end;
end;
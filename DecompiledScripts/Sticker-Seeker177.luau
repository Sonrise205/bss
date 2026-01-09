local v0 = require(game.ReplicatedStorage.StickerSeeker);
local v1 = {};
table.insert(v1, {
    Name = "Sticker-Seeker", 
    DisplayName = function(v2, v3) --[[ Line: 10 ]] --[[ Name: DisplayName ]]
        -- upvalues: v0 (copy)
        local v4 = v0.GetQuestID(v2);
        if v3 then
            v4 = v4 - 1;
        end;
        return "\240\159\148\142 Sticker-Seeker: Rank " .. v4;
    end, 
    Repeatable = true, 
    Requirements = {
        {
            Type = "Have Bees", 
            Amount = 20
        }
    }, 
    NPC = "Sticker-Seeker", 
    Pool = "Sticker-Seeker", 
    Tasks = v0.GetQuestTasks, 
    Rewards = v0.GetQuestRewards, 
    OnStart = function(v5) --[[ Line: 33 ]] --[[ Name: OnStart ]]
        -- upvalues: v0 (copy)
        print("$$$$$$$  Sticker Seeker On Start");
        return v0.InitHiddenStickerTask(v5);
    end
});
return {
    Quests = v1, 
    QuestNames = {
        "Sticker-Seeker"
    }, 
    Cooldown = 0
};
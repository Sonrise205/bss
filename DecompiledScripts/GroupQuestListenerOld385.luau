local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.Quests);
local _ = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.AlertBoxes);
local _ = require(game.ReplicatedStorage.NPCs);
local v12 = {
    StartChallenge = function(_) --[[ Line: 12 ]]
        require(game.ReplicatedStorage.Gui.RoboChallengeSidePopUp).PushDialogue(nil, "Starting Group Quest Challenge!", 2);
    end, 
    DialogueBox = function(v7) --[[ Line: 18 ]]
        print("got to dbox");
        require(game.ReplicatedStorage.Gui.RoboChallengeSidePopUp).PushDialogue(v7.Title, v7.Text, v7.Dur);
    end, 
    Start = function(v8) --[[ Line: 26 ]]
        require(game.ReplicatedStorage.Gui.QuestMenu).StartGroupQuest(v8);
    end, 
    Update = function(v9) --[[ Line: 45 ]]
        require(game.ReplicatedStorage.Gui.QuestMenu).UpdateGroupQuest(v9);
    end, 
    Complete = function(v10) --[[ Line: 58 ]]
        if v10.IsChallenge then
            local v11 = require(game.ReplicatedStorage.Gui.RoboChallengeSidePopUp);
            if v10.Finish then
                v11.PushFinish(v10.Score, v10.Amulet);
            else
                v11.PushRound(v10.Round, v10.Score, v10.Amulet);
            end;
        elseif v10.Rewards then
            require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(v10.Rewards, "Group Quest Rewards!");
        end;
        require(game.ReplicatedStorage.Gui.QuestMenu).EndGroupQuest();
    end
};
v1.ClientListen("ServerGroupQuestEvent", function(v13, v14) --[[ Line: 96 ]]
    -- upvalues: v12 (copy)
    local v15 = v12[v13];
    if v15 then
        v15(v14);
    end;
end);
return v0;
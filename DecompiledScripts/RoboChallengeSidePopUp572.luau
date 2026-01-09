local v0 = {};
local v1 = script.RoboChallengePopUp:Clone();
local v2 = script.RoboBearDialoguePopUp:Clone();
local _ = require(game.ReplicatedStorage.ScreenInfo);
local _ = require(game.ReplicatedStorage.NumberCommas);
local v5 = require(game.ReplicatedStorage.Gui.PopupStack);
v0.PushDialogue = function(v6, v7, v8) --[[ Line: 19 ]] --[[ Name: PushDialogue ]]
    -- upvalues: v2 (copy), v5 (copy)
    local v9 = v2:Clone();
    if v6 then
        v9.TitleBar.TextLabel.Text = v6;
    end;
    if v7 then
        v9.InfoLabel.Text = v7;
    end;
    if not v8 then
        v8 = 5;
    end;
    v5.Push(v9, v8, true);
end;
v0.PushRound = function(v10, v11, v12) --[[ Line: 37 ]] --[[ Name: PushRound ]]
    -- upvalues: v1 (copy), v5 (copy)
    local v13 = v1:Clone();
    v13.InfoLabel.Text = "Round " .. v10 .. " Complete!";
    v13.ScoreLabel.Text = "Score: " .. v11;
    v13.AmuletLabel.Text = "Amulet: " .. v12;
    v5.Push(v13, 5, true);
end;
v0.PushFinish = function(v14, v15) --[[ Line: 51 ]] --[[ Name: PushFinish ]]
    -- upvalues: v1 (copy), v5 (copy)
    local v16 = v1:Clone();
    v16.InfoLabel.Text = "Times up!";
    v16.ScoreLabel.Text = "Final Score: " .. v14;
    v16.AmuletLabel.Text = "Amulet: " .. v15;
    v5.Push(v16, 3, true);
end;
return v0;
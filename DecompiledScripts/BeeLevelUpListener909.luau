local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.ParticleTools);
local v3 = require(game.ReplicatedStorage.ClientStatCache);
v1.ClientListen("BeeEmote", function(v4, v5) --[[ Line: 12 ]]
    local v6 = require(game.ReplicatedStorage.LocalAnimation.LocalBees).GetByFEID(v4);
    if not v6 then
        return;
    else
        require(game.ReplicatedStorage.Emoter).Run(v6.Body, v5);
        return;
    end;
end);
v1.ClientListen("BeeLevelUp", function(v7, v8, _, v10, v11) --[[ Line: 30 ]]
    -- upvalues: v3 (copy)
    if v7 == "Bond" then
        if v10 then
            require(game.ReplicatedStorage.AlertBoxes):Push(v10, nil, "Pink", false);
            return;
        end;
    elseif v7 == "LevelUp" then
        local v12 = require(game.ReplicatedStorage.Gui.PopupStack);
        local v13 = script.BeeLevelUp:Clone();
        v13.TypeLabel.Text = v8.BeeType .. " Bee";
        v13.LvlLabel.Text = v8.LvlText;
        v13.StatRowGather.Label.Text = v8.GatherText;
        v13.StatRowEnergy.Label.Text = v8.EnergyText;
        v13.StatRowConvert.Label.Text = v8.ConversionText;
        v13.StatRowMovespeed.Label.Text = v8.MovespeedText;
        local l_BeeFace_0 = v13.BeeFace;
        local v15 = require(game.ReplicatedStorage.BeeTypes):Get(v8.BeeType);
        l_BeeFace_0.Image = v15.FaceOutline;
        if v8.Gifted then
            l_BeeFace_0.BackgroundColor3 = v15.GiftedBodyColor;
            l_BeeFace_0.ImageColor3 = v15.GiftedFaceColor;
        else
            l_BeeFace_0.BackgroundColor3 = v15.BodyColor;
            l_BeeFace_0.ImageColor3 = v15.FaceColor;
        end;
        v12.Push(v13, 2);
        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        if v11 then
            v3:Set("Honeycomb", v11);
        end;
    end;
end);
return v0;
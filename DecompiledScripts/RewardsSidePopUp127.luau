local v0 = {};
local l_RewardsPopUp_0 = script.RewardsPopUp;
local v2 = l_RewardsPopUp_0.ItemRewardZone.ItemBox:Clone();
l_RewardsPopUp_0.ItemRewardZone.ItemBox:Destroy();
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_RewardsPopUp_0);
local v3 = require(game.ReplicatedStorage.NumberCommas);
local v4 = require(game.ReplicatedStorage.Gui.PopupStack);
v0.Push = function(v5, v6) --[[ Line: 16 ]] --[[ Name: Push ]]
    -- upvalues: l_RewardsPopUp_0 (copy), v3 (copy), v2 (copy), v4 (copy)
    local v7 = l_RewardsPopUp_0:Clone();
    local v8 = 0;
    local v9 = {};
    local v10 = require(game.ReplicatedStorage.EggTypes);
    local v11 = {};
    for _, v13 in ipairs(v5) do
        local v14 = true;
        if v13.Category == "Eggs" then
            local v15 = v10.Get(v13.Type);
            if not v15 then
                warn("no reward type " .. tostring(v13.Type));
            end;
            if v15.Hidden then
                v14 = false;
            end;
        end;
        if v14 then
            table.insert(v11, v13);
        end;
    end;
    for _, v17 in ipairs(v11) do
        if v17.Category == "Honey" then
            v8 = v8 + v17.Amount;
        elseif v17.Category == "Eggs" or v17.Category == "Buff" or v17.Category == "Beequip" or v17.Category == "Sticker" then
            table.insert(v9, v17);
        end;
    end;
    if v8 > 0 then
        v7.HoneyReward.Visible = true;
        v7.HoneyReward.TextLabel.Text = "x" .. v3(v8);
    else
        v7.HoneyReward.Visible = false;
    end;
    if v6 then
        v7.TitleBar.TextLabel.Text = v6;
    else
        v7.TitleBar.TextLabel.Text = "Quest Rewards!";
    end;
    local v18 = #v9;
    if v18 > 0 then
        local v19 = 3;
        local v20 = 2;
        local v21 = v19 * v20;
        while v21 < v18 do
            v19 = v19 + 1;
            v20 = v20 + 1;
            v21 = v19 * v20;
        end;
        local v22 = Vector2.new(220, 170.6).X / v19;
        local v23 = v22 * 0.8;
        local v24 = {};
        local v25 = require(game.ReplicatedStorage.ItemPackages);
        for _, v27 in ipairs(v9) do
            local v28 = v2:Clone();
            v28.Size = UDim2.new(0, v23, 0, v23);
            v28.Image = v25.Icon(v27);
            local v29 = v27.Amount or 1;
            v28.TextLabel.Text = "x" .. v3(v29);
            if v27.RewardMsg then
                v28.MsgLbl.Text = v27.RewardMsg;
                v28.MsgLbl.Visible = true;
            else
                v28.MsgLbl.Visible = false;
            end;
            table.insert(v24, v28);
        end;
        for v30, v31 in ipairs(v24) do
            local v32 = v30 - 1;
            local v33 = v32 % v19 * v22;
            local v34 = math.floor(v32 / v19) * v22;
            v31.Parent = v7.ItemRewardZone;
            v31.Position = UDim2.new(0.03, v33, 0.055, v34);
        end;
    end;
    v4.Push(v7, 3);
end;
return v0;
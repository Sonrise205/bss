local v0 = {};
local v1 = require(game.ReplicatedStorage.RetroChallengeUtils);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = 0;
local v8 = nil;
v0.Init = function() --[[ Line: 20 ]] --[[ Name: Init ]]
    -- upvalues: v2 (copy), v0 (copy)
    v2.ClientListen("RetroChallengeBeeSelect", v0.ShowBeeSelectScreen);
    v2.ClientListen("RetroChallengeUpdateButtons", v0.UpdateTycoonButtons);
    v2.ClientListen("RetroChallengeRoundStart", v0.SendRoundStartMessages);
    v2.ClientListen("RetroChallengeGameOver", v0.ShowEndScreen);
    task.spawn(function() --[[ Line: 27 ]]
        -- upvalues: v0 (ref)
        while true do
            v0.UpdateTycoonButtons();
            wait(3);
        end;
    end);
    v0.ShowChallengeGui();
    task.spawn(function() --[[ Line: 37 ]]
        -- upvalues: v0 (ref)
        wait(3);
        v0.ShowStartMessages();
    end);
    local l_ClassicPlayerBarrier_0 = workspace.ClassicMinigame:WaitForChild("ClassicPlayerBarrier");
    l_ClassicPlayerBarrier_0.CanCollide = true;
    task.spawn(function() --[[ Line: 46 ]]
        -- upvalues: l_ClassicPlayerBarrier_0 (copy)
        local v10 = require(game.ReplicatedStorage.ClientStatTools);
        while true do
            if wait(0.2) then
                local v11 = v10.GetCache();
                if v11 and v11.Transient and v11.Transient.ClaimedHive then
                    l_ClassicPlayerBarrier_0:Destroy();
                    return;
                end;
            else
                return;
            end;
        end;
    end);
end;
v0.ShowChallengeGui = function() --[[ Line: 66 ]] --[[ Name: ShowChallengeGui ]]
    -- upvalues: v5 (ref), v7 (ref), v8 (ref), v6 (ref), v1 (copy), v0 (copy)
    local v12 = require(game.ReplicatedStorage.ScreenInfo);
    local v13 = v12.GetScreenGui();
    local l_RetroChallengeInfo_0 = v13:WaitForChild("ChallengeInfo"):WaitForChild("RetroChallengeInfo");
    v12.ResizeGui(l_RetroChallengeInfo_0);
    v5 = script.RetroGuiTopMenu:Clone();
    local l_GameStats_0 = workspace.ClassicMinigame:WaitForChild("GameStats");
    local l_l_GameStats_0_FirstChild_0 = l_GameStats_0:FindFirstChild("Round", true);
    local l_l_RetroChallengeInfo_0_FirstChild_0 = l_RetroChallengeInfo_0:FindFirstChild("WaveLabel", true);
    local function _() --[[ Line: 93 ]] --[[ Name: updateTextRound ]]
        -- upvalues: l_l_GameStats_0_FirstChild_0 (copy), l_l_RetroChallengeInfo_0_FirstChild_0 (copy), v5 (ref), v7 (ref), v8 (ref)
        local v18 = tostring(l_l_GameStats_0_FirstChild_0.Value);
        l_l_RetroChallengeInfo_0_FirstChild_0.Text = "ROUND: " .. v18;
        v5.TopMenuFrame2:FindFirstChild("RoundLabel").Text = "ROUND " .. v18;
        v7 = l_l_GameStats_0_FirstChild_0.Value;
        if v7 > 0 and v8 then
            v8:Destroy();
        end;
    end;
    l_l_GameStats_0_FirstChild_0.Changed:Connect(function(_) --[[ Line: 105 ]]
        -- upvalues: l_l_GameStats_0_FirstChild_0 (copy), l_l_RetroChallengeInfo_0_FirstChild_0 (copy), v5 (ref), v7 (ref), v8 (ref)
        local v21 = tostring(l_l_GameStats_0_FirstChild_0.Value);
        l_l_RetroChallengeInfo_0_FirstChild_0.Text = "ROUND: " .. v21;
        v5.TopMenuFrame2:FindFirstChild("RoundLabel").Text = "ROUND " .. v21;
        v7 = l_l_GameStats_0_FirstChild_0.Value;
        if v7 > 0 and v8 then
            v8:Destroy();
        end;
    end);
    local v22 = tostring(l_l_GameStats_0_FirstChild_0.Value);
    l_l_RetroChallengeInfo_0_FirstChild_0.Text = "ROUND: " .. v22;
    v5.TopMenuFrame2:FindFirstChild("RoundLabel").Text = "ROUND " .. v22;
    v7 = l_l_GameStats_0_FirstChild_0.Value;
    if v7 > 0 and v8 then
        v8:Destroy();
    end;
    v22 = l_GameStats_0:FindFirstChild("HiveHealth", true);
    local l_l_RetroChallengeInfo_0_FirstChild_1 = l_RetroChallengeInfo_0:FindFirstChild("HiveHealth", true);
    local l_v5_FirstChild_0 = v5:FindFirstChild("HeartFrame", true);
    local v25 = 10;
    local function v28() --[[ Line: 118 ]] --[[ Name: updateHPText ]]
        -- upvalues: v22 (copy), l_l_RetroChallengeInfo_0_FirstChild_1 (copy), v25 (ref), l_v5_FirstChild_0 (copy)
        local l_Value_0 = v22.Value;
        l_l_RetroChallengeInfo_0_FirstChild_1.Text = "Hive HP: " .. tostring(l_Value_0);
        while l_Value_0 < v25 do
            local l_l_v5_FirstChild_0_FirstChild_0 = l_v5_FirstChild_0:FindFirstChild("Heart" .. tostring(v25));
            if l_l_v5_FirstChild_0_FirstChild_0 then
                l_l_v5_FirstChild_0_FirstChild_0:Destroy();
            end;
            v25 = v25 - 1;
        end;
    end;
    v22.Changed:Connect(function(_) --[[ Line: 131 ]]
        -- upvalues: v28 (copy)
        v28();
    end);
    v28();
    local v30 = require(game.ReplicatedStorage.TimeString);
    local l_l_GameStats_0_FirstChild_1 = l_GameStats_0:FindFirstChild("SecondsUntilNextWave", true);
    local l_l_RetroChallengeInfo_0_FirstChild_2 = l_RetroChallengeInfo_0:FindFirstChild("WaveTimerLabel", true);
    local function _() --[[ Line: 144 ]] --[[ Name: updateTimerText ]]
        -- upvalues: v30 (copy), l_l_GameStats_0_FirstChild_1 (copy), l_l_RetroChallengeInfo_0_FirstChild_2 (copy), v5 (ref)
        local v33 = v30(l_l_GameStats_0_FirstChild_1.Value);
        l_l_RetroChallengeInfo_0_FirstChild_2.Text = "Next Round Spawns In: " .. v33;
        v5.TopMenuFrame2:FindFirstChild("ClockLabel").Text = v33;
    end;
    l_l_GameStats_0_FirstChild_1.Changed:Connect(function(_) --[[ Line: 149 ]]
        -- upvalues: v30 (copy), l_l_GameStats_0_FirstChild_1 (copy), l_l_RetroChallengeInfo_0_FirstChild_2 (copy), v5 (ref)
        local v36 = v30(l_l_GameStats_0_FirstChild_1.Value);
        l_l_RetroChallengeInfo_0_FirstChild_2.Text = "Next Round Spawns In: " .. v36;
        v5.TopMenuFrame2:FindFirstChild("ClockLabel").Text = v36;
    end);
    local v37 = v30(l_l_GameStats_0_FirstChild_1.Value);
    l_l_RetroChallengeInfo_0_FirstChild_2.Text = "Next Round Spawns In: " .. v37;
    v5.TopMenuFrame2:FindFirstChild("ClockLabel").Text = v37;
    v6 = v5.TopMenuFrame2:FindFirstChild("BrickLabel");
    v37 = require(game.ReplicatedStorage.NumberCommas);
    local v38 = require(game.ReplicatedStorage.Utils.MoneyLib);
    for v39 = 1, v1.MAX_PLAYERS do
        local l_FirstChild_0 = l_GameStats_0.Players:FindFirstChild("Player" .. v39);
        if l_FirstChild_0 then
            local l_l_RetroChallengeInfo_0_FirstChild_3 = l_RetroChallengeInfo_0:FindFirstChild("PlayerInfo" .. v39, true);
            if l_l_RetroChallengeInfo_0_FirstChild_3 then
                local l_TotalHoney_0 = l_FirstChild_0.TotalHoney;
                l_TotalHoney_0.Changed:Connect(function() --[[ Line: 176 ]] --[[ Name: updateHoneyTxt ]]
                    -- upvalues: l_l_RetroChallengeInfo_0_FirstChild_3 (copy), v38 (copy), l_TotalHoney_0 (copy)
                    l_l_RetroChallengeInfo_0_FirstChild_3.PlayerHoney.Text = v38.NumToString(l_TotalHoney_0.Value);
                end);
                local l_TotalDamage_0 = l_FirstChild_0.TotalDamage;
                l_TotalDamage_0.Changed:Connect(function() --[[ Line: 182 ]] --[[ Name: updateDamageTxt ]]
                    -- upvalues: l_l_RetroChallengeInfo_0_FirstChild_3 (copy), v38 (copy), l_TotalDamage_0 (copy)
                    l_l_RetroChallengeInfo_0_FirstChild_3.PlayerDamage.Text = v38.NumToString(l_TotalDamage_0.Value);
                end);
                local l_PlayerName_0 = l_FirstChild_0.PlayerName;
                l_PlayerName_0.Changed:Connect(function() --[[ Line: 189 ]] --[[ Name: updateNameTxt ]]
                    -- upvalues: l_l_RetroChallengeInfo_0_FirstChild_3 (copy), l_PlayerName_0 (copy)
                    l_l_RetroChallengeInfo_0_FirstChild_3.PlayerName.Text = l_PlayerName_0.Value;
                end);
                local l_Bricks_0 = l_FirstChild_0.Bricks;
                l_Bricks_0.Changed:Connect(function() --[[ Line: 195 ]] --[[ Name: updateBricksTxt ]]
                    -- upvalues: v37 (copy), l_Bricks_0 (copy), l_l_RetroChallengeInfo_0_FirstChild_3 (copy)
                    local v46 = v37(l_Bricks_0.Value);
                    l_l_RetroChallengeInfo_0_FirstChild_3.PlayerBricks.Text = v46;
                end);
                l_l_RetroChallengeInfo_0_FirstChild_3.PlayerHoney.Text = v38.NumToString(l_TotalHoney_0.Value);
                l_l_RetroChallengeInfo_0_FirstChild_3.PlayerDamage.Text = v38.NumToString(l_TotalDamage_0.Value);
                l_l_RetroChallengeInfo_0_FirstChild_3.PlayerName.Text = l_PlayerName_0.Value;
                local v47 = v37(l_Bricks_0.Value);
                l_l_RetroChallengeInfo_0_FirstChild_3.PlayerBricks.Text = v47;
            end;
        end;
    end;
    v0.UpdateBrickDisplay();
    v5.Parent = v13:FindFirstChild("UnderPopUpFrame", true);
    l_RetroChallengeInfo_0.Visible = true;
    task.spawn(function() --[[ Line: 220 ]]
        -- upvalues: v0 (ref)
        wait(1);
        v0.UpdateBrickDisplay();
    end);
end;
v0.Refresh = function() --[[ Line: 229 ]] --[[ Name: Refresh ]]
    -- upvalues: v0 (copy)
    v0.UpdateBrickDisplay();
end;
v0.UpdateBrickDisplay = function(v48) --[[ Line: 233 ]] --[[ Name: UpdateBrickDisplay ]]
    -- upvalues: v6 (ref)
    if not v6 then
        return;
    else
        if not v48 then
            local v49 = require(game.ReplicatedStorage.ClientStatTools).GetCache();
            if v49 then
                v48 = v49.Eggs.Brick;
            end;
        end;
        v6.Text = require(game.ReplicatedStorage.NumberCommas)(v48 or 0);
        return;
    end;
end;
v0.ShowMessage = function() --[[ Line: 251 ]] --[[ Name: ShowMessage ]]

end;
v0.ShowBeeSelectScreen = function(v50) --[[ Line: 268 ]] --[[ Name: ShowBeeSelectScreen ]]
    -- upvalues: v3 (ref), v2 (copy), v4 (ref)
    if v3 then
        return;
    else
        local v51 = require(game.ReplicatedStorage.ScreenInfo);
        local v52 = script.BeeSelectScreen:Clone();
        v51.ResizeGui(v52);
        local _ = require(game.ReplicatedStorage.Gui.BeeFaceGui);
        local v54 = require(game.ReplicatedStorage.BeeTypes);
        local v55 = require(game.ReplicatedStorage.BeeStats);
        local v56 = time();
        for v57, v58 in ipairs(v50) do
            local l_FirstChild_1 = v52.Frame:FindFirstChild("Choice" .. v57);
            local v60 = v54:Get(v58.Type);
            local v61 = v55.HasTrait(v58, "Gifted");
            local v62 = v58.Type .. " Bee";
            if v61 then
                v62 = "\226\152\133 " .. v62;
            end;
            if v58.Rental then
                v62 = v62 .. "\n(Rental)";
            end;
            l_FirstChild_1.BeeName.Text = v62;
            local l_BeeFace_0 = l_FirstChild_1.BeeFace;
            l_BeeFace_0.Image = v60.FaceOutline;
            l_BeeFace_0.ImageColor3 = if v61 then v60.GiftedFaceColor else v60.FaceColor;
            l_BeeFace_0.BackgroundColor3 = if v61 then v60.GiftedBodyColor else v60.BodyColor;
            l_FirstChild_1.BeeLvl.Text = "Level: " .. tostring(v58.Lvl);
            local v64 = "Beequip: ";
            local v65 = v55.GetBeequip(v58);
            v64 = if v65 then v64 .. require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v65):GetDisplayName() else v64 .. "None";
            l_FirstChild_1.Beequip.Text = v64;
            local v66 = nil;
            local v67 = v55.GetMutations(v58);
            if v67 then
                for v68, v69 in pairs(v67) do
                    v66 = "Mutation: " .. require(game.ReplicatedStorage.BeeStats.BeeMutations).Description(v68, v69);
                    break;
                end;
            end;
            if not v66 then
                v66 = "Mutation: None";
            end;
            l_FirstChild_1.BeeMutation.Text = v66;
            l_FirstChild_1.Button.MouseButton1Click:Connect(function() --[[ Line: 347 ]]
                -- upvalues: v56 (copy), v2 (ref), v57 (copy), v4 (ref), v52 (copy)
                if time() - v56 < 1 then
                    return;
                else
                    v2.ClientCall("RetroChallengeBeeSelect", v57);
                    game.ReplicatedStorage.Gui.RetroChallengeGui.SelectSound:Play();
                    v4 = nil;
                    v52:Destroy();
                    return;
                end;
            end);
        end;
        v52.Parent = v51.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
        v52.Visible = true;
        v4 = v52;
        return;
    end;
end;
v0.PlaySong = function(v70) --[[ Line: 379 ]] --[[ Name: PlaySong ]]
    local l_FirstChild_2 = script.Songs:FindFirstChild(v70);
    if not l_FirstChild_2 then
        return;
    else
        l_FirstChild_2:Play();
        return;
    end;
end;
local v72 = Color3.fromRGB(0, 255, 0);
local v73 = Color3.fromRGB(199, 39, 28);
v0.UpdateTycoonButtonAppearance = function(v74) --[[ Line: 391 ]] --[[ Name: UpdateTycoonButtonAppearance ]]
    -- upvalues: v3 (ref), v72 (copy), v73 (copy)
    if v3 then
        return;
    else
        local v75 = require(game.ReplicatedStorage.ClientStatTools);
        local v76 = v75.GetCache();
        if not v76 or not v76.Transient or not v76.Transient.RetroChallengeData then
            return;
        else
            local v77 = true;
            if v74:FindFirstChild("ButtonEnabled") then
                v77 = v77 and v74.ButtonEnabled.Value;
            end;
            if v77 and v74:FindFirstChild("Requirements") then
                local v78 = require(v74.Requirements);
                if v78 then
                    v77 = v75.CheckReqs(v78);
                end;
            end;
            if v77 and v74:FindFirstChild("UseOnce") then
                local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
                if v74.Buyers:FindFirstChild(l_LocalPlayer_0.Name) then
                    v77 = false;
                end;
            end;
            local v80 = require(game.ReplicatedStorage.StatTools);
            local v81, _ = require(v74:FindFirstChild("Cost"))(v76);
            if v77 then
                if v81 then
                    if not v80.HasItem(v76, v81) then
                        v77 = false;
                    end;
                else
                    v77 = false;
                end;
            end;
            v74.Button.Color = if v77 then v72 else v73;
            local v83 = require(v74:FindFirstChild("Description"))(v76);
            v74.Button.BillboardGui.Text.Text = v83;
            return;
        end;
    end;
end;
v0.UpdateTycoonButtons = function() --[[ Line: 448 ]] --[[ Name: UpdateTycoonButtons ]]
    -- upvalues: v0 (copy)
    local l_Children_0 = game.Workspace.ClassicMinigame.TycoonButtons:GetChildren();
    for _, v86 in ipairs(l_Children_0) do
        v0.UpdateTycoonButtonAppearance(v86);
    end;
end;
v0.SendRoundStartMessages = function(_) --[[ Line: 459 ]] --[[ Name: SendRoundStartMessages ]]

end;
v0.ShowStartMessages = function() --[[ Line: 464 ]] --[[ Name: ShowStartMessages ]]
    -- upvalues: v8 (ref), v7 (ref)
    if v8 then
        return;
    elseif v7 > 0 then
        return;
    else
        local v88 = {
            "Claim a hive! the monsters will spawn soon....", 
            "if 10 of them reach the hives, you all LOSE!!!", 
            "dont worry if your bees don't leave the hive. Theyre LOCKED at first", 
            "Use your Bricks to unlock Bees. also maybe a Sword (it's pretty good but not OP)", 
            "Get more Bricks from beating monsters and buy them with honey, and from Brick Blooms (w/e you will figure it out xD)", 
            "iuf you got no bees (cause ur a noob), you can unlock rental bees...", 
            "(Lvl up rental bees with bricks so they are better and hit higher lvl monsters)", 
            "The more rounds u survive, the better ur rewards.... good luckkkkk!!!!!!"
        };
        local l_Message_0 = Instance.new("Message");
        v8 = l_Message_0;
        l_Message_0.Parent = workspace;
        for _, v91 in ipairs(v88) do
            l_Message_0.Text = v91;
            wait(5);
            if l_Message_0.Parent == nil then
                return;
            end;
        end;
        l_Message_0:Destroy();
        v8 = nil;
        return;
    end;
end;
v0.ShowEndScreen = function(v92) --[[ Line: 497 ]] --[[ Name: ShowEndScreen ]]
    -- upvalues: v3 (ref), v4 (ref), v5 (ref), v2 (copy), v73 (copy)
    if v3 then
        return;
    else
        v3 = true;
        if v4 then
            v4:Destroy();
            v4 = nil;
        end;
        local v93 = script.RetroChallengeEndScreen:Clone();
        local v94 = require(game.ReplicatedStorage.ScreenInfo);
        v94.ResizeGui(v93);
        local v95 = {
            BricksCollected = {
                Prefix = "Bricks Collected", 
                ServerPercent = true
            }, 
            DamageDealt = {
                Prefix = "Damage Dealt", 
                ServerPercent = true
            }, 
            FinalScore = {
                Prefix = "Final SCore"
            }, 
            RoundsCompleted = {
                Prefix = "Rounds Completed"
            }
        };
        local v96 = require(game.ReplicatedStorage.NumberCommas);
        for v97, v98 in pairs(v95) do
            local l_v93_FirstChild_0 = v93:FindFirstChild(v97);
            local v100 = v98.Prefix .. ": ";
            local v101 = v92[v97] or 0;
            v100 = v100 .. v96(v101);
            if v98.ServerPercent then
                local v102 = v92["Server" .. v97];
                if v102 and v102 > 0 then
                    v100 = v100 .. " (" .. math.floor(math.clamp(v101 / math.max(v102, 1), 0, 1) * 100 + 0.5) .. "% of server)";
                end;
            end;
            l_v93_FirstChild_0.Text = v100;
        end;
        local l_Rewards_0 = v92.Rewards;
        if l_Rewards_0 and #l_Rewards_0 > 0 then
            local l_v93_FirstChild_1 = v93:FindFirstChild("RewardsFrame", true);
            for _, v106 in ipairs(l_Rewards_0) do
                local v107 = script.RewardSlot:Clone();
                local v108 = v106.Amount or 1;
                if v108 == 1 then
                    v107.CountLbl.Visible = false;
                else
                    v107.CountLbl.Text = "x" .. v96(v108);
                    v107.CountLbl.Visible = true;
                end;
                local v109 = require(game.ReplicatedStorage.ItemPackages).Icon(v106);
                if not v109 then
                    warn("no item icon img for reward: ", v106);
                end;
                v107.Image = v109;
                v107.Parent = l_v93_FirstChild_1;
            end;
        end;
        if v5 then
            v5:Destroy();
            v5 = nil;
        end;
        local l_LobbyButton_0 = v93:FindFirstChild("LobbyButton");
        local v111 = false;
        l_LobbyButton_0.MouseButton1Click:Connect(function() --[[ Line: 619 ]]
            -- upvalues: v111 (ref), v2 (ref)
            if v111 then
                return;
            else
                v111 = true;
                v2.ClientCall("RetroChallengeReturnToLobby");
                return;
            end;
        end);
        if v92.RoundsCompleted >= 30 then
            v93:FindFirstChild("TitleBar").Text = "YOU BEAT ALL THE MONSTERS!!!! for now...";
        end;
        v93.Parent = v94.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
        v93.Visible = true;
        local v112 = require(game.ReplicatedStorage.CameraTools);
        v112.DisablePlayerMovement();
        v112.EnableBlur("RetroGameOver", function() --[[ Line: 642 ]]

        end);
        local l_Children_1 = game.Workspace.ClassicMinigame.TycoonButtons:GetChildren();
        for _, v115 in ipairs(l_Children_1) do
            v115.Button.Color = v73;
        end;
        return;
    end;
end;
return v0;
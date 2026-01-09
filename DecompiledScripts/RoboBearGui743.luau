local v0 = {};
local v1 = require(game.ReplicatedStorage.RoboBearChallengeConstants);
local v2 = nil;
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = nil;
local v12 = nil;
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = nil;
local v17 = nil;
local v18 = nil;
local v19 = false;
local v20 = nil;
local v21 = false;
local v22 = 0;
local v23 = false;
local v24 = false;
local v25 = nil;
local v26 = nil;
local v27 = 0;
local v28 = 0;
local v29 = 0;
local v30 = nil;
local v31 = nil;
local function v35(v32, v33) --[[ Line: 71 ]] --[[ Name: setGamepadHighlightContext ]]
    -- upvalues: v31 (ref)
    local l_GuiService_0 = game.GuiService;
    if v31 then
        l_GuiService_0:RemoveSelectionGroup(v31);
        v31 = nil;
    end;
    if not v32 or not v33 then
        l_GuiService_0.GuiNavigationEnabled = false;
        l_GuiService_0.SelectedObject = nil;
        return;
    else
        v31 = v32;
        require(game.ReplicatedStorage.Gui.GamepadUtil).DisableCursor();
        l_GuiService_0.GuiNavigationEnabled = true;
        l_GuiService_0:AddSelectionTuple(v32, unpack(v33));
        l_GuiService_0:Select(v33[1].Parent);
        return;
    end;
end;
local l_ROUND_DURATION_0 = v1.ROUND_DURATION;
v0.GetActiveChallengeData = function() --[[ Line: 112 ]] --[[ Name: GetActiveChallengeData ]]
    local v37 = require(game.ReplicatedStorage.ClientStatCache).Get();
    if not v37 then
        return nil;
    elseif not v37.RoboChallenges then
        return nil;
    else
        return v37.RoboChallenges.ActiveChallenge, v37;
    end;
end;
v0.Init = function(v38) --[[ Line: 122 ]] --[[ Name: Init ]]
    -- upvalues: v21 (ref), v0 (copy), v22 (ref), v23 (ref), v2 (ref), v3 (ref), v5 (ref), v4 (ref), v9 (ref), v10 (ref), v17 (ref), v18 (ref), v26 (ref), v27 (ref), v6 (ref), v7 (ref), v8 (ref), v28 (ref), v11 (ref), v12 (ref), v1 (copy), v29 (ref), v14 (ref), v24 (ref), v15 (ref), v16 (ref), v19 (ref), v13 (ref), v30 (ref)
    local v39 = require(game.ReplicatedStorage.MusicPlayer);
    local v40 = require(game.ReplicatedStorage.Events);
    v40.ClientListen("RoboBearBeeSelect", function(v41, v42, v43) --[[ Line: 130 ]]
        -- upvalues: v39 (copy), v21 (ref), v0 (ref)
        v39.SetClientOverrideSong("RBCLoading");
        v21 = true;
        v0.OpenPromptBox();
        v0.ShowBeeOptions(v41, v42, v43);
    end);
    v40.ClientListen("RoboBearUpgradeSelect", function(v44, _) --[[ Line: 139 ]]
        -- upvalues: v39 (copy), v22 (ref), v0 (ref)
        v39.SetClientOverrideSong("RBCLoading");
        v22 = v22 + 1;
        v0.OpenPromptBox();
        v0.ShowUpgradeOptions(v44);
    end);
    v40.ClientListen("RoboBearQuestSelect", function(v46, v47) --[[ Line: 147 ]]
        -- upvalues: v39 (copy), v23 (ref), v0 (ref)
        v39.SetClientOverrideSong("RBCLoading");
        v23 = true;
        v0.OpenPromptBox();
        v0.ShowQuestOptions(v46, v47);
    end);
    v40.ClientListen("RoboBearRoundStart", function(v48, v49) --[[ Line: 157 ]]
        -- upvalues: v0 (ref), v39 (copy)
        local v50 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v50 then
            return;
        else
            v50.RoboChallenges = v48;
            v0.InitInfoBox(v49);
            v0.ClosePromptBox();
            v39.SetClientOverrideSong("Digitize");
            return;
        end;
    end);
    v40.ClientListen("RoboBearRoundEnd", function(v51, v52) --[[ Line: 174 ]]
        -- upvalues: v0 (ref), v39 (copy)
        local v53 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v53 then
            return;
        else
            v53.RoboChallenges = v51;
            v0.ClosePromptBox();
            v0.CloseInfoBox();
            local l_ActiveChallenge_0 = v51.ActiveChallenge;
            if not l_ActiveChallenge_0 then
                return;
            else
                if v52 then
                    require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(v52, "Round " .. tostring(l_ActiveChallenge_0.Round) .. " Rewards!");
                end;
                v39.SetClientOverrideSong(nil);
                return;
            end;
        end;
    end);
    v40.ClientListen("RoboBearChallengeEnd", function(v55, v56) --[[ Line: 199 ]]
        -- upvalues: v0 (ref), v39 (copy)
        local v57 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v57 then
            return;
        else
            v57.RoboChallenges = v55;
            v0.CloseInfoBox();
            v0.OpenPromptBox();
            v0.ShowEndScreen(v56);
            v39.SetClientOverrideSong("RBCLoading");
            return;
        end;
    end);
    v2 = v38:WaitForChild("RoboBearPrompt");
    v2.Visible = false;
    local v58 = require(game.ReplicatedStorage.ScreenInfo);
    local l_v2_FirstChild_0 = v2:FindFirstChild("MainFrame", true);
    v58.ResizeGui(l_v2_FirstChild_0, nil, 0.5);
    v3 = l_v2_FirstChild_0:FindFirstChild("BeeSelectScreen", true);
    v5 = v2:FindFirstChild("BeeLog", true);
    v4 = table.create(4);
    v9 = v2:FindFirstChild("UpgradeLog", true);
    v10 = v9:FindFirstChild("UGEntry");
    v10.Parent = nil;
    v17 = v38:WaitForChild("ChallengeInfo"):FindFirstChild("RBChallengeInfo");
    v18 = v17.Position;
    local v60 = {};
    for v61 = 1, 4 do
        local l_v3_FirstChild_0 = v3:FindFirstChild("Button" .. v61, true);
        v4[v61] = l_v3_FirstChild_0;
        l_v3_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 257 ]]
            -- upvalues: v21 (ref), v60 (copy), l_v3_FirstChild_0 (copy), v26 (ref), v61 (copy), v27 (ref), v40 (copy)
            if not v21 then
                return;
            else
                local v63 = v60[l_v3_FirstChild_0] or 0;
                local v64 = os.clock();
                if v64 - v63 < 0.25 then
                    return;
                else
                    v60[l_v3_FirstChild_0] = v64;
                    if not v26 then
                        return;
                    elseif not v26[v61] then
                        return;
                    elseif time() - v27 < 0.3 then
                        return;
                    else
                        v40.ClientCall("RoboBearBeeSelect", v61);
                        v21 = false;
                        return;
                    end;
                end;
            end;
        end);
    end;
    v6 = l_v2_FirstChild_0:FindFirstChild("UpgradeSelectScreen", true);
    v7 = table.create(4);
    v8 = table.create(4);
    for v65 = 1, 4 do
        local l_FirstChild_0 = v6:FindFirstChild("ButtonFrame"):FindFirstChild("Button" .. v65);
        v7[v65] = l_FirstChild_0;
        l_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 307 ]]
            -- upvalues: v60 (copy), l_FirstChild_0 (copy), v28 (ref), v0 (ref), v65 (copy), v40 (copy)
            local v67 = v60[l_FirstChild_0] or 0;
            local v68 = os.clock();
            if v68 - v67 < 0.25 then
                return;
            else
                v60[l_FirstChild_0] = v68;
                if time() - v28 < 0.3 then
                    return;
                else
                    local v69, _ = v0.GetActiveChallengeData();
                    if not v69 then
                        return;
                    else
                        local l_ActiveUpgradeOptions_0 = v69.ActiveUpgradeOptions;
                        if not l_ActiveUpgradeOptions_0 then
                            return;
                        elseif not l_ActiveUpgradeOptions_0[v65] then
                            return;
                        else
                            v40.ClientCall("RoboBearUpgradeSelect", v65);
                            return;
                        end;
                    end;
                end;
            end;
        end);
        local l_FirstChild_1 = v6:FindFirstChild("LockFrame"):FindFirstChild("Button" .. v65);
        v8[v65] = l_FirstChild_1;
        l_FirstChild_1.MouseButton1Click:Connect(function() --[[ Line: 356 ]]
            -- upvalues: v60 (copy), l_FirstChild_0 (copy), v65 (copy), l_FirstChild_1 (copy), v40 (copy)
            local v73 = v60[l_FirstChild_0] or 0;
            if os.clock() - v73 < 0.25 then
                return;
            else
                local v74 = require(game.ReplicatedStorage.ClientStatCache).Get();
                if not v74 then
                    return;
                else
                    local l_ActiveChallenge_1 = v74.RoboChallenges.ActiveChallenge;
                    if not l_ActiveChallenge_1 then
                        return;
                    else
                        local l_ActiveUpgradeOptions_1 = l_ActiveChallenge_1.ActiveUpgradeOptions;
                        if not l_ActiveUpgradeOptions_1 then
                            return;
                        else
                            local v77 = l_ActiveUpgradeOptions_1[v65];
                            if not v77 then
                                return;
                            else
                                local v78 = not v77[3];
                                v77[3] = v78;
                                l_FirstChild_1.ImageTransparency = v78 and 0 or 0.85;
                                v40.ClientCall("RoboBearUpgradeLock", v65, v78);
                                return;
                            end;
                        end;
                    end;
                end;
            end;
        end);
    end;
    v11 = l_v2_FirstChild_0:FindFirstChild("QuestSelectScreen", true);
    v12 = table.create(v1.NUM_QUEST_OPTIONS);
    for v79 = 1, v1.NUM_QUEST_OPTIONS do
        local l_v11_FirstChild_0 = v11:FindFirstChild("Button" .. v79, true);
        v12[v79] = l_v11_FirstChild_0;
        l_v11_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 400 ]]
            -- upvalues: v23 (ref), v60 (copy), l_v11_FirstChild_0 (copy), v29 (ref), v40 (copy), v79 (copy)
            if not v23 then
                return;
            else
                local v81 = v60[l_v11_FirstChild_0] or 0;
                local v82 = os.clock();
                if v82 - v81 < 0.25 then
                    return;
                else
                    v60[l_v11_FirstChild_0] = v82;
                    if time() - v29 < 0.3 then
                        return;
                    else
                        v40.ClientCall("RoboBearQuestSelect", v79);
                        v23 = false;
                        return;
                    end;
                end;
            end;
        end);
    end;
    v14 = v2:FindFirstChild("StartRoundButton", true);
    v14.MouseButton1Click:Connect(function() --[[ Line: 433 ]]
        -- upvalues: v60 (copy), v14 (ref), v24 (ref), v40 (copy), v0 (ref), v39 (copy)
        local v83 = v60[v14] or 0;
        local v84 = os.clock();
        if v84 - v83 < 0.25 then
            return;
        else
            v60[v14] = v84;
            if v24 then
                v24 = false;
                v40.ClientCall("RoboBearClaimRewards");
                v0.ClosePromptBox();
                v39.SetClientOverrideSong(nil);
                return;
            else
                v40.ClientCall("RoboBearRoundStart");
                return;
            end;
        end;
    end);
    v15 = v2:FindFirstChild("RerollButton", true);
    v15.MouseButton1Click:Connect(function() --[[ Line: 456 ]]
        -- upvalues: v60 (copy), v15 (ref), v40 (copy)
        local v85 = v60[v15] or 0;
        local v86 = os.clock();
        if v86 - v85 < 0.25 then
            return;
        else
            v60[v15] = v86;
            v40.ClientCall("RoboBearReroll");
            return;
        end;
    end);
    v16 = v17.MainFrame.EndRoundButton;
    v16.MouseButton1Click:Connect(function() --[[ Line: 475 ]]
        -- upvalues: v60 (copy), v14 (ref), v19 (ref), v40 (copy)
        local v87 = v60[v14] or 0;
        local v88 = os.clock();
        if v88 - v87 < 0.25 then
            return;
        else
            v60[v14] = v88;
            if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("End the Robo Bear Challenge?") then
                local v89 = not v19;
                v40.ClientCall("RoboBearRoundEnd", v89);
            end;
            return;
        end;
    end);
    v13 = l_v2_FirstChild_0:FindFirstChild("EndScreen", true);
    v30 = true;
end;
v0.OpenPromptBox = function() --[[ Line: 501 ]] --[[ Name: OpenPromptBox ]]
    -- upvalues: v30 (ref), v2 (ref), v25 (ref)
    if not v30 then
        return;
    elseif v2.Visible then
        return;
    else
        v2.Visible = true;
        local v90 = require(game.ReplicatedStorage.LocalCameraTools);
        v90.DisablePlayerMovement();
        v90.EnableBlur("RBC");
        require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
        if not v25 then
            local l_RunService_0 = game:GetService("RunService");
            local l_v2_FirstChild_1 = v2:FindFirstChild("CogLeft", true);
            local l_v2_FirstChild_2 = v2:FindFirstChild("CogRight", true);
            v25 = l_RunService_0.RenderStepped:Connect(function(v94) --[[ Line: 524 ]]
                -- upvalues: l_v2_FirstChild_1 (copy), l_v2_FirstChild_2 (copy)
                local v95 = v94 * 20;
                local l_l_v2_FirstChild_1_0 = l_v2_FirstChild_1;
                l_l_v2_FirstChild_1_0.Rotation = l_l_v2_FirstChild_1_0.Rotation + v95;
                l_l_v2_FirstChild_1_0 = l_v2_FirstChild_2;
                l_l_v2_FirstChild_1_0.Rotation = l_l_v2_FirstChild_1_0.Rotation - v95;
            end);
        end;
        return;
    end;
end;
v0.ClosePromptBox = function() --[[ Line: 534 ]] --[[ Name: ClosePromptBox ]]
    -- upvalues: v30 (ref), v2 (ref), v35 (copy), v25 (ref)
    if not v30 then
        return;
    elseif not v2.Visible then
        return;
    else
        v2.Visible = false;
        require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
        v35(nil, nil);
        if v25 then
            v25:Disconnect();
            v25 = nil;
        end;
        local v97 = require(game.ReplicatedStorage.LocalCameraTools);
        v97.EnablePlayerMovement();
        v97.DisableBlur("RBC");
        return;
    end;
end;
v0.ShowBeeOptions = function(v98) --[[ Line: 554 ]] --[[ Name: ShowBeeOptions ]]
    -- upvalues: v30 (ref), v26 (ref), v27 (ref), v4 (ref), v1 (copy), v15 (ref), v2 (ref), v3 (ref), v6 (ref), v11 (ref), v13 (ref), v14 (ref), v24 (ref), v0 (copy), v35 (copy)
    if not v30 then
        return;
    else
        local v99 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v99 then
            return;
        else
            v26 = v98;
            v27 = time();
            local v100 = require(game.ReplicatedStorage.StatTools);
            local v101 = require(game.ReplicatedStorage.BeeStats);
            local v102 = #v98;
            for v103 = 1, v102 do
                local v104 = v98[v103];
                local v105 = v104[1];
                local v106 = v104[2];
                local v107 = v100.GetBeeFile(v99, v105, v106);
                if v107 then
                    local v108 = v4[v103];
                    local v109 = v107.Type .. " Bee (Lvl " .. tostring(v107.Lvl) .. ")";
                    local v110 = v101.HasTrait(v107, "Gifted");
                    if v110 then
                        v109 = "\226\152\133 " .. v109;
                    end;
                    v108.Text1.Text = v109;
                    local v111 = require(game.ReplicatedStorage.BeeTypes):Get(v107.Type);
                    v108.ImageLabel.Image = v111.FaceOutline;
                    v108.ImageLabel.ImageColor3 = if v110 then v111.GiftedFaceColor else v111.FaceColor;
                    v108.ImageLabel.BackgroundColor3 = if v110 then v111.GiftedBodyColor else v111.BodyColor;
                    v108.BackgroundColor3 = v111.RarityColor3;
                    local v112 = "Beequip: ";
                    local v113 = v101.GetBeequip(v107);
                    v112 = if v113 then v112 .. require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v113):GetDisplayName() .. ", " else v112 .. "None, ";
                    local v114 = nil;
                    local v115 = v101.GetMutations(v107);
                    if v115 then
                        for v116, v117 in pairs(v115) do
                            v114 = require(game.ReplicatedStorage.BeeStats.BeeMutations).Description(v116, v117);
                            break;
                        end;
                    end;
                    if not v114 then
                        v114 = "None";
                    end;
                    v112 = v112 .. "Mutation: " .. v114;
                    v108.Text2.TextScaled = false;
                    v108.Text2.Text = v112;
                    v108.Visible = true;
                    v108.Text2.TextScaled = not v108.Text2.TextFits;
                end;
            end;
            if v102 < 4 then
                for v118 = v102 + 1, 4 do
                    v4[v118].Visible = false;
                end;
            end;
            local l_ActiveChallenge_2 = v99.RoboChallenges.ActiveChallenge;
            local v120 = v1.GetBeeRerollCost(l_ActiveChallenge_2.RoundBeeRerolls, l_ActiveChallenge_2.Round);
            v15.Text1.Text = "Reroll (Cost: " .. v120 .. " Cogs)";
            local v121 = v99.Eggs.Cog or 0;
            v2.MainFrame.CogsTxt.Text = "Cogs: " .. tostring(v121);
            local v122 = v120 <= v121;
            local v123 = not v122 and 0.75 or 0;
            v15.BackgroundTransparency = v123;
            v15.UIStroke.Transparency = v123;
            v15.AutoButtonColor = v120 <= v121;
            v15.Visible = true;
            v3.Visible = true;
            v6.Visible = false;
            v11.Visible = false;
            v13.Visible = false;
            v14.Visible = false;
            v24 = false;
            v0.UpdateActiveBeeIcons();
            if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                local v124 = {};
                for v125 = 1, v102 do
                    local v126 = v4[v125];
                    if v126.Visible then
                        table.insert(v124, v126);
                    end;
                end;
                if v122 then
                    table.insert(v124, v15);
                end;
                v35("RBCBeeSelectGroup", v124);
            end;
            return;
        end;
    end;
end;
v0.UpdateActiveBeeIcons = function(v127) --[[ Line: 738 ]] --[[ Name: UpdateActiveBeeIcons ]]
    -- upvalues: v0 (copy), v30 (ref), v5 (ref), v2 (ref)
    v0.UpdateActiveUpgradeIcons();
    if not v30 then
        return;
    else
        local v128 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v128 then
            return;
        else
            if not v127 then
                v127 = v128.RoboChallenges.ActiveChallenge;
                if not v127 then
                    return;
                end;
            end;
            local v129 = require(game.ReplicatedStorage.StatTools);
            local v130 = require(game.ReplicatedStorage.BeeStats);
            for _, v132 in ipairs(v5:GetChildren()) do
                if v132.Name == "BIcon" then
                    v132:Destroy();
                end;
            end;
            local l_ActiveBees_0 = v127.ActiveBees;
            if not l_ActiveBees_0 then
                return;
            else
                local v134 = 0;
                for v135, v136 in pairs(l_ActiveBees_0) do
                    for v137, _ in pairs(v136) do
                        local v139 = v129.GetBeeFile(v128, v135, v137);
                        local v140 = require(game.ReplicatedStorage.BeeTypes):Get(v139.Type);
                        local l_ImageLabel_0 = Instance.new("ImageLabel");
                        l_ImageLabel_0.Name = "BIcon";
                        local v142 = v130.HasTrait(v139, "Gifted");
                        l_ImageLabel_0.Image = v140.FaceOutline;
                        l_ImageLabel_0.ImageColor3 = if v142 then v140.GiftedFaceColor else v140.FaceColor;
                        l_ImageLabel_0.BackgroundColor3 = if v142 then v140.GiftedBodyColor else v140.BodyColor;
                        l_ImageLabel_0.Parent = v5;
                        v134 = v134 + 1;
                    end;
                end;
                v2:FindFirstChild("ActiveBeesTxt", true).Text = "Active Bees (" .. tostring(v134) .. ")";
                return;
            end;
        end;
    end;
end;
v0.ShowUpgradeOptions = function(v143) --[[ Line: 809 ]] --[[ Name: ShowUpgradeOptions ]]
    -- upvalues: v30 (ref), v28 (ref), v0 (copy), v2 (ref), v6 (ref), v7 (ref), v8 (ref), v1 (copy), v15 (ref), v3 (ref), v11 (ref), v13 (ref), v14 (ref), v24 (ref), v35 (copy)
    if not v30 then
        return;
    else
        local v144 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v144 then
            return;
        else
            local l_ActiveChallenge_3 = v144.RoboChallenges.ActiveChallenge;
            if not l_ActiveChallenge_3 then
                return;
            else
                v28 = time();
                l_ActiveChallenge_3.ActiveUpgradeOptions = v143;
                v0.UpdateActiveUpgradeLockIcons();
                v0.UpdateActiveBeeIcons();
                local _ = require(game.ReplicatedStorage.StatTools);
                local v147 = require(game.ReplicatedStorage.RBCUpgrades);
                local _ = require(game.ReplicatedStorage.BeeStats);
                local v149 = require(game.ReplicatedStorage.Buffs);
                local v150 = #v143;
                local v151 = v147.GetUpgrades();
                local l_ActiveUpgrades_0 = l_ActiveChallenge_3.ActiveUpgrades;
                local v153 = {};
                for _, v155 in ipairs(l_ActiveUpgrades_0) do
                    v153[v155[1]] = v155[2];
                end;
                local v156 = require(game.ReplicatedStorage.BeeTypes);
                local v157 = v144.Eggs.Cog or 0;
                v2.MainFrame.CogsTxt.Text = "Cogs: " .. tostring(v157);
                v6.Visible = true;
                for v158 = 1, v150 do
                    local v159 = v143[v158];
                    local v160 = v7[v158];
                    if v159 == "None" then
                        v160.Visible = true;
                        v160.BackgroundTransparency = 1;
                        for _, v162 in ipairs(v160:GetChildren()) do
                            if v162:IsA("GuiObject") then
                                v162.Visible = false;
                            end;
                        end;
                        v8[v158].Visible = false;
                    else
                        v160.BackgroundTransparency = 0;
                        for _, v164 in ipairs(v160:GetChildren()) do
                            if v164:IsA("GuiObject") then
                                v164.Visible = true;
                            end;
                        end;
                        local v165 = v159[1];
                        local v166 = v159[2];
                        local v167 = v151[v165];
                        local v168 = (v153[v165] or 0) + 1;
                        v168 = math.min(v167.MaxStacks, v168);
                        v160.BackgroundColor3 = v156.RarityColor(v167.Rarity);
                        v160.TextTitle.Text = "<b>[" .. v165 .. "]</b> <font size=\"15\">LVL " .. tostring(v168) .. " (Max " .. tostring(v167.MaxStacks) .. ")</font>";
                        local v169 = v149.GetModDescArray(v165, v168);
                        local v170 = "";
                        for v171, v172 in ipairs(v169) do
                            if v171 > 1 then
                                v170 = v170 .. ", ";
                            end;
                            local v173 = v172[1] or "error";
                            if not v167.ForcedDesc then
                                v173 = string.gsub(v173, " ", "\226\160\128");
                            end;
                            v170 = v170 .. "<font color=" .. (v172[2] and "\"#ff6040\"" or "\"#5aff5a\"") .. "> " .. v173 .. "</font>";
                        end;
                        v160.TextBuffs.Text = v170;
                        v160.TextCost.Text = "Cost: " .. tostring(v166) .. " Cogs";
                        v160.TextCost.TextColor3 = Color3.fromRGB(30, 30, 30);
                        v160.TextCost.TextStrokeTransparency = 1;
                        v160.FadeOut.Visible = v157 < v166;
                        v160.AutoButtonColor = v166 <= v157;
                        v160.Visible = true;
                        v160.TextBuffs.TextScaled = false;
                        v160.TextBuffs.TextScaled = not v160.TextBuffs.TextFits;
                        v8[v158].Visible = true;
                    end;
                end;
                if v150 < 4 then
                    for v174 = v150 + 1, 4 do
                        v7[v174].Visible = false;
                        v8[v174].Visible = false;
                    end;
                end;
                local v175 = v1.GetUpgradeRerollCost(l_ActiveChallenge_3.RoundUpgradeRerolls, l_ActiveChallenge_3.Round);
                v15.Text1.Text = "Reroll (Cost: " .. v175 .. " Cogs)";
                local v176 = v157 < v175 and 0.75 or 0;
                v15.BackgroundTransparency = v176;
                v15.UIStroke.Transparency = v176;
                v15.AutoButtonColor = v175 <= v157;
                v3.Visible = false;
                v11.Visible = false;
                v13.Visible = false;
                v14.Text1.Text = "START ROUND";
                v14.Visible = true;
                v24 = false;
                if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                    local v177 = {};
                    for _, v179 in ipairs(v7) do
                        if v179.Visible and v179.BackgroundTransparency < 1 then
                            table.insert(v177, v179);
                        end;
                    end;
                    for _, v181 in ipairs(v8) do
                        if v181.Visible then
                            table.insert(v177, v181);
                        end;
                    end;
                    if v15.Visible and v15.AutoButtonColor then
                        table.insert(v177, v15);
                    end;
                    table.insert(v177, v14);
                    v35("RBCUpgradeSelectGroup", v177);
                end;
                return;
            end;
        end;
    end;
end;
v0.UpdateActiveUpgradeLockIcons = function() --[[ Line: 1018 ]] --[[ Name: UpdateActiveUpgradeLockIcons ]]
    -- upvalues: v30 (ref), v1 (copy), v8 (ref)
    if not v30 then
        return;
    else
        local v182 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v182 then
            return;
        else
            local l_ActiveChallenge_4 = v182.RoboChallenges.ActiveChallenge;
            if not l_ActiveChallenge_4 then
                return;
            else
                local v184 = l_ActiveChallenge_4.ActiveUpgradeOptions or {};
                for v185 = 1, v1.MAX_UPGRADE_OPTIONS do
                    local v186 = v184[v185];
                    local v187 = v8[v185];
                    if not v186 then
                        v187.Visible = false;
                    else
                        v187.ImageTransparency = v186[3] and 0 or 0.85;
                        v187.Visible = true;
                    end;
                end;
                return;
            end;
        end;
    end;
end;
v0.UpdateActiveUpgradeIcons = function(v188) --[[ Line: 1053 ]] --[[ Name: UpdateActiveUpgradeIcons ]]
    -- upvalues: v30 (ref), v9 (ref), v10 (ref)
    if not v30 then
        return;
    else
        local v189 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v189 then
            return;
        else
            if not v188 then
                v188 = v189.RoboChallenges.ActiveChallenge;
                if not v188 then
                    return;
                end;
            end;
            for _, v191 in ipairs(v9:GetChildren()) do
                if v191:IsA("ImageLabel") then
                    v191:Destroy();
                end;
            end;
            local v192 = require(game.ReplicatedStorage.Buffs);
            local v193 = require(game.ReplicatedStorage.BeeTypes);
            local v194 = require(game.ReplicatedStorage.RBCUpgrades).GetUpgrades();
            local l_ActiveUpgrades_1 = v188.ActiveUpgrades;
            local v196 = #l_ActiveUpgrades_1;
            while v196 > 0 do
                local v197 = l_ActiveUpgrades_1[v196];
                local v198 = v197[1];
                local v199 = v197[2];
                local v200 = v10:Clone();
                v200.TitleLbl.Text = v198 .. " (LVL " .. v199 .. ")";
                v200.Parent = v9;
                local v201 = v194[v198];
                if v201 then
                    v200.BackgroundColor3 = v193.RarityColor(v201.Rarity);
                end;
                local v202 = v192.GetModDescArray(v198, v199);
                local v203 = "";
                for v204, v205 in ipairs(v202) do
                    if v204 > 1 then
                        v203 = v203 .. "\n";
                    end;
                    local v206 = v205[1];
                    v203 = v203 .. "<font color=" .. (v205[2] and "\"#ff6040\"" or "\"#5aff5a\"") .. "> " .. v206 .. "</font>";
                end;
                v200.DescLbl.Text = v203;
                v200.DescLbl.TextScaled = false;
                v200.DescLbl.TextScaled = not v200.DescLbl.TextFits;
                v196 = v196 - 1;
            end;
            return;
        end;
    end;
end;
v0.ShowQuestOptions = function(v207, v208) --[[ Line: 1126 ]] --[[ Name: ShowQuestOptions ]]
    -- upvalues: v30 (ref), v29 (ref), v2 (ref), v15 (ref), v0 (copy), v1 (copy), v12 (ref), v11 (ref), v6 (ref), v3 (ref), v14 (ref), v13 (ref), v24 (ref), v35 (copy)
    if not v30 then
        return;
    else
        local v209 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v209 then
            return;
        else
            local l_ActiveChallenge_5 = v209.RoboChallenges.ActiveChallenge;
            if not l_ActiveChallenge_5 then
                return;
            else
                v29 = time();
                v2:FindFirstChild("TitleBar", true):FindFirstChild("Title").Text = "Robo Bear Challenge: Round " .. tostring(l_ActiveChallenge_5.Round);
                if l_ActiveChallenge_5.QuestRerolls < v208 then
                    local v211 = math.floor(v208 - l_ActiveChallenge_5.QuestRerolls + 0.25);
                    v15.Text1.Text = "Reroll (" .. v211 .. " Remaining)";
                    v15.Visible = true;
                    v15.BackgroundTransparency = 0;
                    v15.UIStroke.Transparency = 0;
                    v15.AutoButtonColor = true;
                else
                    v15.Visible = false;
                end;
                v0.UpdateActiveBeeIcons();
                v0.UpdateActiveUpgradeIcons();
                local v212 = require(game.ReplicatedStorage.Quests);
                for v213 = 1, v1.NUM_QUEST_OPTIONS do
                    local v214 = v207[v213];
                    local v215 = v12[v213];
                    for v216, v217 in ipairs(v214.Tasks) do
                        local v218 = v212.GetTaskDescription(v209, v217);
                        local l_v215_FirstChild_0 = v215:FindFirstChild("TaskLbl" .. v216);
                        if not l_v215_FirstChild_0 then
                            print("no tasklbl " .. v216);
                        end;
                        l_v215_FirstChild_0.Text = "\226\128\162 " .. v218;
                        l_v215_FirstChild_0.TextScaled = false;
                        l_v215_FirstChild_0.Visible = true;
                        l_v215_FirstChild_0.TextScaled = not l_v215_FirstChild_0.TextFits;
                    end;
                    local v220 = #v214.Tasks;
                    while v220 < v1.MAX_QUEST_TASKS do
                        v220 = v220 + 1;
                        v215:FindFirstChild("TaskLbl" .. v220).Visible = false;
                    end;
                    v215.RewardLbl.Text = "Reward: " .. tostring(v214.Reward) .. " Cogs";
                end;
                local v221 = v209.Eggs.Cog or 0;
                v2.MainFrame.CogsTxt.Text = "Cogs: " .. tostring(v221);
                v11.Visible = true;
                v6.Visible = false;
                v3.Visible = false;
                v14.Visible = false;
                v13.Visible = false;
                v24 = false;
                if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                    local v222 = {
                        v12[1], 
                        v12[2], 
                        v15, 
                        v14
                    };
                    v35("RBCQuestSelectGroup", v222);
                end;
                return;
            end;
        end;
    end;
end;
v0.ShowEndScreen = function(v223) --[[ Line: 1227 ]] --[[ Name: ShowEndScreen ]]
    -- upvalues: v30 (ref), v0 (copy), v1 (copy), v13 (ref), v2 (ref), v14 (ref), v24 (ref), v11 (ref), v6 (ref), v3 (ref), v15 (ref), v35 (copy)
    if not v30 then
        return;
    elseif not require(game.ReplicatedStorage.ClientStatCache).Get() then
        return;
    else
        local l_ChallengeData_0 = v223.ChallengeData;
        local l_RoundsCompleted_0 = v223.RoundsCompleted;
        local l_TotalCogs_0 = l_ChallengeData_0.TotalCogs;
        local l_Score_0 = v223.Score;
        if v223.CachedChallenge then
            v0.UpdateActiveBeeIcons();
            v0.UpdateActiveUpgradeIcons();
        end;
        local v228 = nil;
        v228 = v1.MAX_ROUND <= l_RoundsCompleted_0 and "Victory!" or "Time's up! Game Over";
        v13:FindFirstChild("PromptDescription").Text = v228;
        v2:FindFirstChild("TitleBar", true):FindFirstChild("Title").Text = "Robo Bear Challenge";
        local v229 = "Rounds Completed: " .. l_RoundsCompleted_0;
        if v223.HighRound then
            v229 = v229 .. " (New Record!)";
        end;
        v229 = v229 .. "\nTotal Cogs: " .. l_TotalCogs_0;
        if v223.HighCogs then
            v229 = v229 .. " (New Record!)";
        end;
        v229 = v229 .. "\nFinal Score: " .. require(game.ReplicatedStorage.NumberCommas)(l_Score_0);
        if v223.HighScore then
            v229 = v229 .. " (New Record!)";
        end;
        local l_InfoLbl_0 = v13:FindFirstChild("InfoLbl");
        l_InfoLbl_0.TextScaled = false;
        l_InfoLbl_0.Text = v229;
        l_InfoLbl_0.TextScaled = not l_InfoLbl_0.TextFits;
        v14.Text1.Text = "CLAIM REWARDS!";
        local v231 = require(game.ReplicatedStorage.NumberCommas);
        local l_RewardFrame_0 = v13:FindFirstChild("RewardFrame");
        local l_RewardSlot1_0 = l_RewardFrame_0:FindFirstChild("RewardSlot1");
        local l_Rewards_0 = v223.Rewards;
        local v235 = l_Rewards_0[#l_Rewards_0];
        table.remove(l_Rewards_0, #l_Rewards_0);
        local l_Amount_0 = v235.Amount;
        v13:FindFirstChild("HoneyLbl").Text = "x" .. v231(l_Amount_0);
        local v237 = #l_Rewards_0 < 6 and 80 or 70;
        l_RewardFrame_0:FindFirstChild("UIGridLayout").CellSize = UDim2.new(0, v237, 0, v237);
        local v238 = require(game.ReplicatedStorage.ItemPackages);
        for v239 = 1, 7 do
            local v240 = l_Rewards_0[v239];
            local v241 = "RewardSlot" .. v239;
            local l_l_RewardFrame_0_FirstChild_0 = l_RewardFrame_0:FindFirstChild(v241);
            do
                local l_l_l_RewardFrame_0_FirstChild_0_0 = l_l_RewardFrame_0_FirstChild_0;
                if v240 then
                    if not l_l_l_RewardFrame_0_FirstChild_0_0 then
                        l_l_l_RewardFrame_0_FirstChild_0_0 = l_RewardSlot1_0:Clone();
                        l_l_l_RewardFrame_0_FirstChild_0_0.Name = v241;
                        l_l_l_RewardFrame_0_FirstChild_0_0.Parent = l_RewardFrame_0;
                        l_l_l_RewardFrame_0_FirstChild_0_0.Visible = true;
                    end;
                    local v244 = v240.Amount or 1;
                    if v244 == 1 then
                        l_l_l_RewardFrame_0_FirstChild_0_0.CountLbl.Visible = false;
                    else
                        l_l_l_RewardFrame_0_FirstChild_0_0.CountLbl.Text = "x" .. v231(v244);
                        l_l_l_RewardFrame_0_FirstChild_0_0.CountLbl.Visible = true;
                    end;
                    local v245 = v238.Icon(v240);
                    if not v245 then
                        warn("no item icon img for reward: ", v240);
                    end;
                    l_l_l_RewardFrame_0_FirstChild_0_0.Image = v245;
                    l_l_l_RewardFrame_0_FirstChild_0_0.UIScale.Scale = 0.01;
                    l_l_l_RewardFrame_0_FirstChild_0_0.CountLbl.UIScale.Scale = 0.01;
                    spawn(function() --[[ Line: 1349 ]]
                        -- upvalues: v239 (copy), v13 (ref), l_l_l_RewardFrame_0_FirstChild_0_0 (ref)
                        wait(0.15 * (v239 - 1));
                        if v13.Visible and l_l_l_RewardFrame_0_FirstChild_0_0 and l_l_l_RewardFrame_0_FirstChild_0_0.Visible then
                            require(game.ReplicatedStorage.NumberTween).new({
                                Start = 0.1, 
                                Goal = 1, 
                                Dur = 1, 
                                EasingStyle = Enum.EasingStyle.Elastic, 
                                EasingDir = Enum.EasingDirection.Out, 
                                OnUpdate = function(v246) --[[ Line: 1359 ]] --[[ Name: OnUpdate ]]
                                    -- upvalues: v13 (ref), l_l_l_RewardFrame_0_FirstChild_0_0 (ref)
                                    if v13.Visible and l_l_l_RewardFrame_0_FirstChild_0_0 and l_l_l_RewardFrame_0_FirstChild_0_0.Visible then
                                        l_l_l_RewardFrame_0_FirstChild_0_0.UIScale.Scale = v246;
                                        l_l_l_RewardFrame_0_FirstChild_0_0.CountLbl.UIScale.Scale = v246;
                                    end;
                                end
                            }):Play();
                        end;
                    end);
                elseif v239 > 1 then
                    if l_l_l_RewardFrame_0_FirstChild_0_0 then
                        l_l_l_RewardFrame_0_FirstChild_0_0:Destroy();
                    end;
                else
                    l_l_l_RewardFrame_0_FirstChild_0_0.Visible = false;
                end;
            end;
        end;
        v24 = true;
        v14.Visible = true;
        v11.Visible = false;
        v6.Visible = false;
        v3.Visible = false;
        v15.Visible = false;
        v13.Visible = true;
        if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
            v35("RBCEndScreenGroup", {
                v14
            });
        end;
        return;
    end;
end;
v0.InitInfoBox = function(v247) --[[ Line: 1411 ]] --[[ Name: InitInfoBox ]]
    -- upvalues: v30 (ref), v19 (ref), v17 (ref), l_ROUND_DURATION_0 (copy), v18 (ref), v20 (ref), v0 (copy)
    if not v30 then
        return;
    else
        local v248 = v247 - game.Workspace.ServerTime.Value;
        local v249 = time();
        local v250 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v250 then
            return;
        else
            local l_ActiveChallenge_6 = v250.RoboChallenges.ActiveChallenge;
            if not l_ActiveChallenge_6 then
                return;
            elseif not l_ActiveChallenge_6.ActiveQuest or not l_ActiveChallenge_6.ActiveQuest.Tasks then
                return;
            else
                v19 = false;
                local l_MainFrame_0 = v17.MainFrame;
                local v253 = require(game.ReplicatedStorage.TimeString);
                l_MainFrame_0.TimeLabel.Text = "TIME:" .. v253(l_ROUND_DURATION_0);
                l_MainFrame_0.RoundLabel.Text = "ROUND:" .. tostring(l_ActiveChallenge_6.Round);
                local v254 = v250.Eggs.Cog or 0;
                l_MainFrame_0.CogsLabel.Text = "COGS:" .. tostring(v254);
                local v255 = require(game.ReplicatedStorage.Quests);
                local l_Tasks_0 = l_ActiveChallenge_6.ActiveQuest.Tasks;
                local _ = v255:GetProgression(l_Tasks_0, v250);
                for v258, v259 in ipairs(l_Tasks_0) do
                    local l_FirstChild_2 = l_MainFrame_0.TaskFrame:FindFirstChild("ProgressBar" .. v258);
                    l_FirstChild_2.TextLabel.Text = v255.GetTaskDescription(v250, v259);
                    l_FirstChild_2.TextLabel.TextScaled = false;
                    l_FirstChild_2.FillBar.Size = UDim2.new(0, 0, 1, 0);
                    l_FirstChild_2.Visible = true;
                end;
                local v261 = #l_Tasks_0;
                while v261 < 3 do
                    v261 = v261 + 1;
                    l_MainFrame_0.TaskFrame:FindFirstChild("ProgressBar" .. v261).Visible = false;
                end;
                local v262 = Color3.fromRGB(184, 45, 35);
                local v263 = Color3.fromRGB(230, 66, 44);
                l_MainFrame_0.EndRoundButton.BackgroundColor3 = v263;
                l_MainFrame_0.EndRoundButton.UIStroke.Color = v262;
                l_MainFrame_0.EndRoundButton.Text1.Text = "QUIT";
                v17.Visible = true;
                local v264 = UDim2.new(0, 0, v18.Y.Scale, 0);
                v17:TweenPosition(v264, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true);
                local v265 = v249 + l_ROUND_DURATION_0 - v248;
                local v266 = 0;
                v20 = game:GetService("RunService").RenderStepped:Connect(function(v267) --[[ Line: 1494 ]]
                    -- upvalues: v17 (ref), v266 (ref), v0 (ref), v265 (copy), l_MainFrame_0 (copy), v253 (copy)
                    local l_Cog_0 = v17.Cog;
                    l_Cog_0.Rotation = l_Cog_0.Rotation + 20 * v267;
                    v266 = v266 + v267;
                    if v266 < 1 then
                        return;
                    else
                        v0.ClosePromptBox();
                        l_Cog_0 = math.max(0, (math.ceil(v265 - time())));
                        l_MainFrame_0.TimeLabel.Text = "TIME:" .. v253(l_Cog_0);
                        return;
                    end;
                end);
                return;
            end;
        end;
    end;
end;
v0.UpdateInfoBox = function() --[[ Line: 1519 ]] --[[ Name: UpdateInfoBox ]]
    -- upvalues: v30 (ref), v17 (ref), v19 (ref)
    if not v30 then
        return;
    else
        local v269 = require(game.ReplicatedStorage.ClientStatCache).Get();
        if not v269 then
            return;
        elseif not v269.RoboChallenges then
            return;
        else
            local l_ActiveChallenge_7 = v269.RoboChallenges.ActiveChallenge;
            if not l_ActiveChallenge_7 then
                return;
            elseif not v17.Visible then
                return;
            else
                local l_MainFrame_1 = v17.MainFrame;
                local v272 = require(game.ReplicatedStorage.Quests);
                if not l_ActiveChallenge_7.ActiveQuest or not l_ActiveChallenge_7.ActiveQuest.Tasks then
                    return;
                else
                    local l_Tasks_1 = l_ActiveChallenge_7.ActiveQuest.Tasks;
                    local l_v272_Progression_0 = v272:GetProgression(l_Tasks_1, v269);
                    local v275 = true;
                    for v276, _ in ipairs(l_Tasks_1) do
                        local l_FirstChild_3 = l_MainFrame_1.TaskFrame:FindFirstChild("ProgressBar" .. v276);
                        local v279 = l_v272_Progression_0[v276];
                        if l_FirstChild_3.FillBar.Size.X.Scale < 1 then
                            l_FirstChild_3.FillBar.Size = UDim2.new(v279[1], 0, 1, 0);
                            if v279[1] >= 1 then
                                l_FirstChild_3.TextLabel.TextScaled = false;
                                l_FirstChild_3.TextLabel.Text = l_FirstChild_3.TextLabel.Text .. "\nComplete!";
                                l_FirstChild_3.TextLabel.TextScaled = not l_FirstChild_3.TextLabel.TextFits;
                            else
                                v275 = false;
                            end;
                        end;
                    end;
                    if v275 then
                        v19 = true;
                        local v280 = Color3.fromRGB(119, 225, 62);
                        local v281 = Color3.fromRGB(98, 175, 62);
                        l_MainFrame_1.EndRoundButton.BackgroundColor3 = v280;
                        l_MainFrame_1.EndRoundButton.UIStroke.Color = v281;
                        l_MainFrame_1.EndRoundButton.Text1.Text = "FINISH";
                    end;
                    return;
                end;
            end;
        end;
    end;
end;
v0.CloseInfoBox = function() --[[ Line: 1599 ]] --[[ Name: CloseInfoBox ]]
    -- upvalues: v30 (ref), v20 (ref), v17 (ref), v18 (ref)
    if not v30 then
        return;
    else
        if v20 then
            v20:Disconnect();
            v20 = nil;
        end;
        v17:TweenPosition(v18, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() --[[ Line: 1608 ]]
            -- upvalues: v17 (ref)
            v17.Visible = false;
        end);
        return;
    end;
end;
return v0;
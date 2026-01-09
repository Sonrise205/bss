local v0 = require(game.ReplicatedStorage.CameraTools);
local v1 = require(game.ReplicatedStorage.NPCs);
local v2 = require(game.ReplicatedStorage.ClientStatCache);
local v3 = require(game.ReplicatedStorage.StatReqs);
local _ = require(game.ReplicatedStorage.Quests);
local v5 = require(game.ReplicatedStorage.Events);
local v6 = require(game.ReplicatedStorage.Translate);
local l_Init_0 = script:WaitForChild("Init");
local l_Update_0 = script:WaitForChild("Update");
local _ = script:WaitForChild("Close");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_ScreenGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local l_ActivateButton_0 = l_ScreenGui_0:WaitForChild("ActivateButton");
local l_NPC_0 = l_ScreenGui_0:WaitForChild("NPC");
local l_GuiService_0 = game:GetService("GuiService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v16 = nil;
if l_GuiService_0:IsTenFootInterface() then
    v16 = "Press to continue";
    l_NPC_0.GamepadButtonIcon.Image = l_UserInputService_0:GetImageForKeyCode(Enum.KeyCode.ButtonX);
    l_NPC_0.GamepadButtonIcon.Visible = true;
else
    v16 = l_UserInputService_0.TouchEnabled and "Tap to continue" or "Click to continue";
end;
l_NPC_0.CommandTag.Text = v16;
local v17 = {};
table.insert(v17, l_NPC_0.OptionFrame:FindFirstChild("Option" .. 1));
table.insert(v17, l_NPC_0.OptionFrame:FindFirstChild("Option" .. 2));
table.insert(v17, l_NPC_0.OptionFrame:FindFirstChild("Option" .. 3));
local v18 = 0;
local v19 = require(game.ReplicatedStorage.ScreenInfo);
local l_NameTag_0 = l_NPC_0:WaitForChild("NameTag");
local _ = l_LocalPlayer_0:WaitForChild("PlayerScripts");
local v22 = nil;
local v23 = nil;
local v24 = nil;
local v25 = false;
local v26 = nil;
local v27 = nil;
local v28 = nil;
local v29 = nil;
local v30 = false;
local v31 = nil;
local v32 = nil;
local v33 = nil;
local v34 = false;
local v35 = nil;
local v36 = 0;
local v37 = nil;
local _ = function(v38, _) --[[ Line: 113 ]] --[[ Name: registerCutscene ]]
    -- upvalues: v33 (ref)
    if v33 then
        v33:Destroy();
    end;
    v33 = v38;
    if v38 then
        v38:DoOnComplete(function() --[[ Line: 133 ]]
            -- upvalues: v33 (ref), v38 (copy)
            if v33 ~= v38 then
                return;
            else
                v33 = nil;
                return;
            end;
        end);
    end;
end;
local function _(v41) --[[ Line: 149 ]] --[[ Name: delayPresses ]]
    -- upvalues: v36 (ref), l_NPC_0 (copy)
    if not v41 or v41 <= 0 then
        return;
    else
        v36 = os.clock() + v41;
        l_NPC_0.CommandTag.Text = "";
        return;
    end;
end;
local function _() --[[ Line: 163 ]] --[[ Name: closeReset ]]
    -- upvalues: v26 (ref), v27 (ref), v28 (ref), v30 (ref), v29 (ref), v31 (ref), v32 (ref), v24 (ref), v23 (ref), v22 (ref), v35 (ref), v0 (copy), v33 (ref), l_NPC_0 (copy), v16 (ref), v34 (ref)
    v26 = nil;
    v27 = nil;
    v28 = nil;
    v30 = false;
    v29 = nil;
    v31 = nil;
    v32 = nil;
    v24 = nil;
    v23 = nil;
    v22 = nil;
    v35 = nil;
    v0.CFrame = nil;
    if v33 then
        v33:Destroy();
        v33 = nil;
        l_NPC_0.CommandTag.Text = v16;
    end;
    if v34 then
        v34 = false;
        l_NPC_0.CommandTag.Text = v16;
    end;
end;
local function _() --[[ Line: 195 ]] --[[ Name: forceLeave ]]
    -- upvalues: v25 (ref)
    v25 = true;
end;
local function v47(v45) --[[ Line: 203 ]] --[[ Name: makeIncomingText ]]
    -- upvalues: v29 (ref)
    v29 = {
        Index = 1
    };
    if type(v45) == "string" then
        v29.Text = {
            v45
        };
    else
        v29.Text = v45;
    end;
    v29.Get = function() --[[ Line: 216 ]] --[[ Name: Get ]]
        -- upvalues: v29 (ref)
        if v29.Index > #v29.Text then
            return nil;
        else
            local v46 = v29.Text[v29.Index];
            v29.Index = v29.Index + 1;
            return v46;
        end;
    end;
end;
local function v48(v49) --[[ Line: 235 ]] --[[ Name: resolveDialogueText ]]
    -- upvalues: v48 (copy), v33 (ref), v36 (ref), l_NPC_0 (copy), v2 (copy)
    if not v49 then
        return nil;
    else
        if typeof(v49) == "function" then
            v49 = v49();
            v48(v49);
            if not v49 then
                return nil;
            end;
        end;
        if typeof(v49) == "string" then
            return v49;
        else
            if v49.Cutscene then
                local v50, _ = v49.Cutscene();
                if v33 then
                    v33:Destroy();
                end;
                v33 = v50;
                if v50 then
                    local l_v50_0 = v50 --[[ copy: 2 -> 4 ]];
                    v50:DoOnComplete(function() --[[ Line: 133 ]]
                        -- upvalues: v33 (ref), l_v50_0 (copy)
                        if v33 ~= l_v50_0 then
                            return;
                        else
                            v33 = nil;
                            return;
                        end;
                    end);
                end;
            end;
            if v49.EndCutscene then
                if v33 then
                    v33:Destroy();
                end;
                v33 = nil;
            end;
            if v49.Action then
                v49.Action();
            end;
            if v49.DelayPresses then
                local l_DelayPresses_0 = v49.DelayPresses;
                if l_DelayPresses_0 and l_DelayPresses_0 > 0 then
                    v36 = os.clock() + l_DelayPresses_0;
                    l_NPC_0.CommandTag.Text = "";
                end;
            end;
            if v49.IfHasMet then
                if v2:Get().NPCs[v49.IfHasMet.NPC] ~= nil then
                    return v48(v49.IfHasMet.Say);
                else
                    return v48(v49.Otherwise);
                end;
            elseif v49.IfHasQuest then
                if require(game.ReplicatedStorage.Quests):ActivatedQuests(v49.IfHasQuest.Quest, v2:Get()) then
                    return v48(v49.IfHasQuest.Say);
                else
                    return v48(v49.Otherwise);
                end;
            elseif v49.Text then
                return v48(v49.Text);
            else
                return nil;
            end;
        end;
    end;
end;
local function v60() --[[ Line: 305 ]] --[[ Name: updateOptionText ]]
    -- upvalues: v31 (ref), v2 (copy), v3 (copy), v17 (copy), v48 (copy)
    if not v31 then
        return;
    else
        for v54, v55 in ipairs(v31) do
            local v56 = v2:Get();
            local v57 = not v55.Requirements or v3.Check(v56, v55.Requirements);
            local v58 = v17[v54];
            if v57 then
                v58.TextTransparency = 0;
                v58.AutoButtonColor = true;
            else
                v58.TextTransparency = 0.65;
                v58.AutoButtonColor = false;
            end;
            v58.Visible = true;
            v58.Text = "   \226\128\162 " .. v48(v55.Text);
        end;
        if #v31 < 3 then
            for v59 = #v31 + 1, 3 do
                v17[v59].Visible = false;
            end;
        end;
        return;
    end;
end;
local function v67() --[[ Line: 349 ]] --[[ Name: finishDialogue ]]
    -- upvalues: v31 (ref), l_NPC_0 (copy), v60 (copy), v18 (ref), v17 (copy), v25 (ref), v32 (ref), v5 (copy), v27 (ref), v26 (ref), v28 (ref)
    if v31 then
        local l_Visible_0 = l_NPC_0.OptionFrame.Visible;
        l_NPC_0.OptionFrame.Visible = true;
        v60();
        if not l_Visible_0 then
            v18 = os.clock();
            if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                game.GamepadService:DisableGamepadCursor();
                local l_GuiService_1 = game:GetService("GuiService");
                l_GuiService_1.GuiNavigationEnabled = true;
                l_GuiService_1:AddSelectionTuple("NPCDialogueOptions", unpack(v17));
                l_GuiService_1.SelectedObject = v17[1];
            end;
        end;
        v25 = false;
        return;
    else
        if v32 then
            v5.ClientCall("SelectNPCOption", v32);
            v32 = nil;
        end;
        if v27 ~= nil then
            if v27.GiveQuest then
                local l_GiveQuest_0 = v27.GiveQuest;
                v5.ClientCall("GiveQuest", l_GiveQuest_0);
            elseif v27.GiveQuestFromPool then
                local l_GiveQuestFromPool_0 = v27.GiveQuestFromPool;
                v5.ClientCall("GiveQuestFromPool", l_GiveQuestFromPool_0);
            elseif v27.CompleteQuestFromPool then
                local l_CompleteQuestFromPool_0 = v27.CompleteQuestFromPool;
                v5.ClientCall("CompleteQuestFromPool", l_CompleteQuestFromPool_0);
            elseif v27.CompleteQuest then
                local l_CompleteQuest_0 = v27.CompleteQuest;
                v5.ClientCall("CompleteQuest", l_CompleteQuest_0);
            elseif v27.Action then
                v27.Action();
            end;
        end;
        v25 = true;
        v26 = nil;
        v28 = nil;
        return;
    end;
end;
local function v68() --[[ Line: 447 ]] --[[ Name: incrementDialogue ]]
    -- upvalues: v25 (ref), v28 (ref), v26 (ref), v29 (ref), v67 (copy), v48 (copy), l_NPC_0 (copy), v68 (copy)
    if v25 then
        return;
    elseif v28 == nil then
        return;
    elseif v26 == nil then
        return;
    else
        local v69 = nil;
        if v29 then
            v69 = v29.Get();
            if not v69 then
                v29 = nil;
            end;
        end;
        if not v69 then
            v28 = v28 + 1;
            if v28 <= #v26 then
                v69 = v26[v28];
            else
                return v67();
            end;
        end;
        v69 = v48(v69);
        if v69 then
            if v69 == "#Invisible" then
                l_NPC_0.Visible = false;
                return;
            else
                l_NPC_0.Visible = true;
                local l_TextBox_0 = l_NPC_0:WaitForChild("TextBox");
                l_TextBox_0.TextScaled = false;
                l_TextBox_0.Text = v69;
                l_TextBox_0.TextScaled = not l_TextBox_0.TextFits;
                return;
            end;
        else
            v68();
            return;
        end;
    end;
end;
local v71 = nil;
local v72 = nil;
local v73 = 0;
local function v76(_) --[[ Line: 533 ]] --[[ Name: textBoxClick ]]
    -- upvalues: v34 (ref), v36 (ref), v73 (ref), v71 (ref), l_NPC_0 (copy), v72 (ref), v68 (copy)
    if v34 then
        return;
    elseif v36 and os.clock() < v36 then
        return;
    else
        local v75 = os.clock();
        if v75 - v73 < 0.05 then
            return;
        else
            v73 = v75;
            if not v71 then
                v71 = l_NPC_0.Position;
                v72 = v71 + UDim2.new(0, 0, 0, l_NPC_0.Size.Y.Offset * 0.065);
            end;
            v68();
            l_NPC_0.Position = v72;
            l_NPC_0:TweenPosition(v71, Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.12);
            return;
        end;
    end;
end;
l_NPC_0:WaitForChild("ButtonOverlay").MouseButton1Click:Connect(function(v77) --[[ Line: 558 ]]
    -- upvalues: v76 (copy)
    v76(v77);
end);
local function v78(v79, v80, v81) --[[ Line: 621 ]] --[[ Name: spawnDialogueBox ]]
    -- upvalues: v78 (copy), v26 (ref), v28 (ref), v27 (ref), v48 (copy), l_NPC_0 (copy), v31 (ref)
    local v82 = typeof(v79);
    if v82 == "function" then
        v79 = v79();
        v78(v79, v80, v81);
    elseif v82 == "table" then

    end;
    v26 = v79;
    v28 = 1;
    v27 = v80;
    local v83 = v48(v26[1]);
    if not v83 then
        print("no dialogue text for d ");
        print(v79);
        v83 = "nil";
    end;
    l_NPC_0.TextBox.TextScaled = false;
    l_NPC_0.TextBox.Text = v83;
    l_NPC_0.TextBox.TextScaled = not l_NPC_0.TextBox.TextFits;
    if v81 then
        v31 = v81;
    end;
end;
local v84 = nil;
local function v88(v85) --[[ Line: 673 ]] --[[ Name: selectOption ]]
    -- upvalues: v31 (ref), v2 (copy), v3 (copy), v32 (ref), v30 (ref), l_NPC_0 (copy), l_GuiService_0 (copy), v78 (copy), v84 (ref), v35 (ref)
    if v31 == nil then
        return;
    else
        local v86 = v31[v85];
        if not v86 then
            return;
        else
            if v86.Requirements then
                local v87 = v2:Get();
                if not v3.Check(v87, v86.Requirements) then
                    return;
                end;
            end;
            if v86.SafeSelectionText and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v86.SafeSelectionText) then
                return;
            else
                v32 = v86.ActionTag;
                v30 = false;
                v31 = nil;
                if l_NPC_0.OptionFrame.Visible then
                    l_NPC_0.OptionFrame.Visible = false;
                    l_GuiService_0:RemoveSelectionGroup("NPCDialogueOptions");
                    l_GuiService_0.GuiNavigationEnabled = false;
                    l_GuiService_0.SelectedObject = nil;
                end;
                if v86.Response then
                    v78(v86.Response.Say);
                    return;
                else
                    v84(false, v35);
                    return;
                end;
            end;
        end;
    end;
end;
for v89, v90 in ipairs(v17) do
    v90.MouseButton1Click:Connect(function(_) --[[ Line: 740 ]]
        -- upvalues: v18 (ref), v88 (copy), v89 (copy)
        if os.clock() - v18 < 0.2 then
            return;
        else
            v88(v89);
            return;
        end;
    end);
end;
local function v104(v92, v93) --[[ Line: 752 ]] --[[ Name: updateMenu ]]
    -- upvalues: v1 (copy), v22 (ref), v23 (ref), v35 (ref), v78 (copy), v32 (ref)
    local v94, v95 = v1.ResolveEventPhase(v22);
    local v96 = v23.Events[v94];
    local l_Type_0 = v96.Type;
    local v98, v99 = v1.ResolveOverrideEvent(v22, v93);
    if v95 == "Finish" and not (v98 and v98.Type == "Dialogue") then
        if l_Type_0 == "Single Quest" then
            v35 = nil;
            v78(v96.Finish.Say, {
                CompleteQuest = v96.Quest
            });
            return;
        elseif l_Type_0 == "Repeat Quest" then
            v35 = nil;
            v78(v96.Finish.Say, {
                CompleteQuestFromPool = v96.QuestPool
            });
            return;
        end;
    end;
    if not v92 and v98 then
        if v98.Type == "Single Quest" then
            if v99 == "Start" then
                v35 = v98;
                v78(v98.Start.Say, {
                    GiveQuest = v98.Quest
                });
                return;
            elseif v99 == "Ongoing" then
                if v98.Ongoing then
                    v35 = v98;
                    v78(v98.Ongoing.Say);
                    return;
                end;
            else
                v35 = v98;
                v78(v98.Finish.Say, {
                    CompleteQuest = v98.Quest
                });
                return;
            end;
        else
            local l_Start_0 = v98.Start;
            if l_Start_0.ActionTag then
                v32 = l_Start_0.ActionTag;
            end;
            v35 = v98;
            v78(l_Start_0.Say, nil, v98.Options);
            return;
        end;
    end;
    v35 = nil;
    if l_Type_0 == "Single Quest" then
        if v95 == "Unready" then
            local l_Unready_0 = v96.Unready;
            if l_Unready_0 == nil then
                l_Unready_0 = {
                    Say = {
                        "Hmm..."
                    }
                };
            end;
            v78(l_Unready_0.Say);
            return;
        elseif v95 == "Start" then
            v78(v96.Start.Say, {
                GiveQuest = v96.Quest
            });
            return;
        elseif v95 == "Ongoing" then
            v78(v96.Ongoing.Say);
            return;
        else
            v78(v96.Finish.Say, {
                CompleteQuest = v96.Quest
            });
            return;
        end;
    elseif l_Type_0 == "Repeat Quest" then
        if v95 == "Unready" then
            v78(v96.Unready.Say);
            return;
        elseif v95 == "Start" then
            v78(v96.Start.Say, {
                GiveQuestFromPool = v96.QuestPool
            });
            return;
        elseif v95 == "Ongoing" then
            v78(v96.Ongoing.Say);
            return;
        elseif v95 == "Cooldown" then
            v78(v96.Cooldown.Say);
            return;
        else
            v78(v96.Finish.Say, {
                CompleteQuestFromPool = v96.QuestPool
            });
            return;
        end;
    else
        if l_Type_0 == "Options" then
            if v95 == "Unready" then
                v78(v96.Unready.Say);
                return;
            elseif v95 == "Start" then
                v78(v96.Start.Say, nil, v96.Options);
                return;
            elseif v95 == "Ongoing" then
                v78(v96.Ongoing.Say, nil, v96.Options);
                return;
            elseif v95 == "Finish" then
                v78(v96.Finish.Say, nil, v96.Options);
                return;
            end;
        else
            warn("in dialogue");
            local l_Ongoing_0 = v96.Ongoing;
            if l_Ongoing_0.ActionTag then
                v32 = l_Ongoing_0.ActionTag;
            end;
            local v103 = nil;
            if v96.Ongoing.OnComplete then
                v103 = {
                    Action = v96.Ongoing.OnComplete
                };
            end;
            v78(v96.Ongoing.Say, v103);
        end;
        return;
    end;
end;
v84 = v104;
local v105 = false;
l_Init_0.OnInvoke = function(v106, _) --[[ Line: 972 ]] --[[ Name: OnInvoke ]]
    -- upvalues: l_LocalPlayer_0 (ref), v24 (ref), v22 (ref), v23 (ref), v1 (copy), l_NameTag_0 (copy), v6 (copy), v37 (ref), v0 (copy), v25 (ref), l_ActivateButton_0 (copy), v104 (copy), l_NPC_0 (copy), v105 (ref), v19 (copy), l_UserInputService_0 (copy), v76 (copy)
    l_LocalPlayer_0 = v106;
    v24 = script.ActiveNPC.Value;
    if v24 == nil then
        return "Default";
    else
        v22 = v24.NPC.Value;
        v23 = v1.Get(v22);
        if v23.DisplayName then
            l_NameTag_0.Text = v6(v23.DisplayName);
        else
            l_NameTag_0.Text = v6(v22);
        end;
        v37 = v0.GetActiveCFrame();
        local l_Platform_0 = v24.Platform;
        v25 = false;
        v0.CFrame = CFrame.new(l_Platform_0.CamPos.WorldPosition, l_Platform_0.CamTarget.WorldPosition);
        v0.CameraType = "Scriptable";
        l_ActivateButton_0.Visible = false;
        l_ActivateButton_0.ForceInvisible.Value = true;
        v104();
        l_NPC_0.Visible = true;
        if not v105 then
            v105 = true;
            v19.ResizeGui(l_NPC_0);
        end;
        local _ = l_NPC_0.NameTag.Size;
        require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
        local v110 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
        if v110 then
            v110:Hide();
        end;
        if l_UserInputService_0.GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("NPCDialogueGamepadAdvance", function(_, v112, _) --[[ Line: 1044 ]]
                -- upvalues: l_NPC_0 (ref), v76 (ref)
                if v112 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not l_NPC_0.Visible then
                    return Enum.ContextActionResult.Pass;
                else
                    v76();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonA);
        end;
        return;
    end;
end;
local v114 = 0;
l_Update_0.OnInvoke = function(_, _) --[[ Line: 1066 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v36 (ref), l_NPC_0 (copy), v16 (ref), v114 (ref), v60 (copy), v24 (ref), v25 (ref), v26 (ref), v27 (ref), v28 (ref), v30 (ref), v29 (ref), v31 (ref), v32 (ref), v23 (ref), v22 (ref), v35 (ref), v0 (copy), v33 (ref), v34 (ref)
    local v117 = os.clock();
    if v36 and v36 <= v117 then
        v36 = nil;
        l_NPC_0.CommandTag.Text = v16;
    end;
    if v117 - v114 > 0.25 then
        v114 = v117;
        v60();
    end;
    if v24 and v24:FindFirstChild("Available") and not v24.Available.Value then
        v25 = true;
    end;
    if v25 then
        script.ActiveNPC.Value = nil;
        v26 = nil;
        v27 = nil;
        v28 = nil;
        v30 = false;
        v29 = nil;
        v31 = nil;
        v32 = nil;
        v24 = nil;
        v23 = nil;
        v22 = nil;
        v35 = nil;
        v0.CFrame = nil;
        if v33 then
            v33:Destroy();
            v33 = nil;
            l_NPC_0.CommandTag.Text = v16;
        end;
        if v34 then
            v34 = false;
            l_NPC_0.CommandTag.Text = v16;
        end;
        return "Default";
    else
        return;
    end;
end;
script.IncrementDialogue.OnInvoke = function(_, _, v120) --[[ Line: 1104 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v47 (copy), v68 (copy)
    if v120 then
        v47(v120);
    end;
    v68();
end;
local function v124(_, _) --[[ Line: 1116 ]] --[[ Name: OnInvoke ]]
    -- upvalues: l_NPC_0 (copy), l_ActivateButton_0 (copy), v37 (ref), v0 (copy), l_UserInputService_0 (copy)
    l_NPC_0.Visible = false;
    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();
    l_ActivateButton_0.Visible = true;
    l_ActivateButton_0.ForceInvisible.Value = false;
    if v37 then
        v0.GetActiveCamera().CFrame = v37;
    end;
    local v123 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v123 then
        v123:Reveal();
    end;
    if l_UserInputService_0.GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("NPCDialogueGamepadAdvance");
    end;
end;
script.Close.OnInvoke = v124;
local v0 = {};
local v1 = require(game.ReplicatedStorage.Quests);
local v2 = require(game.ReplicatedStorage.Menus);
local v3 = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.Events);
local v5 = require(game.ReplicatedStorage.NPCs);
local v6 = require(game.ReplicatedStorage.NumberCommas);
local _ = require(game.ReplicatedStorage.TimeString);
local _ = require(game.ReplicatedStorage.GuiColors);
local _ = require(game.ReplicatedStorage.Translation);
local v10 = require(game.ReplicatedStorage.Translate);
v3.WaitUntilLoad();
local l_Value_0 = script:WaitForChild("Color").Value;
local v12 = l_Value_0:lerp(Color3.fromRGB(255, 255, 255), 0.25);
local function _(v13, v14) --[[ Line: 41 ]] --[[ Name: udim2 ]]
    return UDim2.new(v13, 0, v14, 0);
end;
local v16 = {
    EggHunt = {
        BackgroundColor = Color3.fromRGB(209, 200, 140), 
        TitleBarColor = Color3.fromRGB(236, 227, 158), 
        Prefix = "\240\159\144\163"
    }, 
    EggHuntOld = {
        BackgroundColor = Color3.fromRGB(134, 206, 159), 
        TitleBarColor = Color3.fromRGB(144, 239, 173), 
        Prefix = "\240\159\144\163"
    }, 
    Xmas = {
        BackgroundColor = Color3.fromRGB(208, 47, 29), 
        TitleBarColor = Color3.fromRGB(59, 176, 88), 
        TextColor = Color3.fromRGB(238, 238, 238), 
        TextStroke = Color3.fromRGB(58, 58, 58), 
        TitleBarTransparency = 0
    }, 
    TheGames = {
        BackgroundColor = Color3.fromRGB(210, 212, 212), 
        TitleBarColor = Color3.fromRGB(51, 164, 198), 
        TextColor = Color3.fromRGB(238, 238, 238), 
        TextStroke = Color3.fromRGB(37, 90, 113), 
        TitleBarTransparency = 0
    }
};
local function v21() --[[ Line: 104 ]] --[[ Name: makeProtoQuestBox ]]
    -- upvalues: v12 (copy)
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "QuestBox";
    l_Frame_0.BackgroundColor3 = v12;
    l_Frame_0.BorderSizePixel = 0;
    l_Frame_0.Size = UDim2.new(1, 0, 1, 0);
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "TitleBarBG";
    l_TextLabel_0.Font = "Highway";
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.Parent = l_Frame_0;
    l_TextLabel_0.BackgroundColor3 = Color3.new(255, 255, 255);
    l_TextLabel_0.BackgroundTransparency = 0.25;
    l_TextLabel_0.Text = "";
    l_TextLabel_0.TextWrapped = true;
    l_TextLabel_0.Size = UDim2.new(1, 0, 0.26666666666666666, 0);
    l_TextLabel_0.Position = UDim2.new(0, 0, 0, 0);
    l_TextLabel_0.TextSize = 24;
    local v19 = l_TextLabel_0:Clone();
    v19.Name = "TitleBar";
    v19.BackgroundTransparency = 1;
    v19.Position = UDim2.new(0.025, 0, 0, 0);
    v19.Size = UDim2.new(0.9, 0, 1, 0);
    v19.Parent = l_TextLabel_0;
    local l_UIStroke_0 = Instance.new("UIStroke");
    l_UIStroke_0.Name = "TitleStroke";
    l_UIStroke_0.Thickness = 2;
    l_UIStroke_0.Transparency = 1;
    l_UIStroke_0.Parent = v19;
    return l_Frame_0;
end;
local v25 = (function() --[[ Line: 147 ]] --[[ Name: makeProtoTaskBar ]]
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "TaskBar";
    l_Frame_1.BorderSizePixel = 0;
    l_Frame_1.BackgroundColor3 = Color3.fromRGB(244, 108, 85);
    l_Frame_1.Size = UDim2.new(0.9, 0, 0.5, 0);
    l_Frame_1.Position = UDim2.new((1 - l_Frame_1.Size.X.Scale) / 2, 0, 1 - l_Frame_1.Size.Y.Scale - 0.125, 0);
    l_Frame_1.AutoLocalize = false;
    local v23 = l_Frame_1:Clone();
    v23.Name = "FillBar";
    v23.Parent = l_Frame_1;
    v23.BackgroundColor3 = Color3.fromRGB(110, 255, 96);
    v23.AnchorPoint = Vector2.new(0, 0);
    v23.Position = UDim2.new(0, 0, 0, 0);
    v23.Size = UDim2.new(1, 0, 1, 0);
    local l_TextLabel_1 = Instance.new("TextLabel");
    l_TextLabel_1.Name = "Description";
    l_TextLabel_1.Font = "Highway";
    l_TextLabel_1.BorderSizePixel = 0;
    l_TextLabel_1.Parent = l_Frame_1;
    l_TextLabel_1.BackgroundColor3 = Color3.new(255, 255, 255);
    l_TextLabel_1.BackgroundTransparency = 1;
    l_TextLabel_1.Text = "Temp";
    l_TextLabel_1.TextWrapped = true;
    l_TextLabel_1.Size = UDim2.new(1, 0, 1, 0);
    l_TextLabel_1.Position = UDim2.new(0, 0, 0, 0);
    l_TextLabel_1.TextSize = 16;
    l_TextLabel_1.AutoLocalize = false;
    return l_Frame_1;
end)();
local v26 = v21();
local v27 = require(game.ReplicatedStorage.ScreenInfo);
v27.ResizeGui(v25);
v27.ResizeGui(v26);
local v28 = 1;
local v29 = nil;
local v30 = nil;
local v31 = -1;
local v32 = nil;
local _ = {};
local function v53(v34) --[[ Line: 220 ]] --[[ Name: makeQuestBox ]]
    -- upvalues: v1 (copy), v26 (copy), v3 (copy), v16 (copy), v25 (copy), v10 (copy)
    local v35 = v1:Get(v34);
    if not v35 then
        return nil;
    elseif v35.Hidden then
        return nil;
    elseif v35.Expiration and require(game.ReplicatedStorage.OsTime)() >= v35.Expiration then
        return nil;
    else
        local v36 = {
            Quest = v35, 
            Pos = UDim2.new(0, 0, 0, 0), 
            Height = 0, 
            Obj = v26:Clone(), 
            TaskBars = {}, 
            TaskBarProgs = {}
        };
        local l_Tasks_0 = v35.Tasks;
        if type(l_Tasks_0) == "function" then
            l_Tasks_0 = l_Tasks_0(v3:Get());
        end;
        local v38 = #l_Tasks_0;
        local v39 = v38 + 0.75 + v38 * 0.25 + 0.25;
        local v40 = 1 / v39;
        local v41 = 0.25 / v39;
        local v42 = nil;
        v42 = if v35.DisplayName then v35.DisplayName else v34;
        if type(v42) == "function" then
            v42 = v42(v3:Get());
        end;
        local v43 = nil;
        if v35.Theme then
            v43 = v16[v35.Theme];
        end;
        if v43 and v43.Prefix then
            v42 = v43.Prefix .. " " .. v42 .. " " .. v43.Prefix;
        end;
        local l_TitleBar_0 = v36.Obj.TitleBarBG.TitleBar;
        l_TitleBar_0.TextScaled = false;
        l_TitleBar_0.Text = v42;
        l_TitleBar_0:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 296 ]]
            -- upvalues: l_TitleBar_0 (copy)
            l_TitleBar_0.TextScaled = not l_TitleBar_0.TextFits;
        end);
        local l_TitleBarBG_0 = v36.Obj.TitleBarBG;
        local v46 = 0.75 / v39;
        l_TitleBarBG_0.Size = UDim2.new(1, 0, v46, 0);
        l_TitleBarBG_0 = 0.75 / v39;
        v36.Height = v39;
        v36.TaskBarsToProgDescs = {};
        for v47, v48 in ipairs(l_Tasks_0) do
            local v49 = v25:Clone();
            v49.Parent = v36.Obj;
            local l_Description_0 = v48.Description;
            if l_Description_0 == nil then
                l_Description_0 = v1.GetTaskDescription(v3:Get(), v48);
            end;
            if type(l_Description_0) ~= "string" then
                l_Description_0 = l_Description_0(v3:Get());
                if type(l_Description_0) == "function" then
                    warn("error task", v48);
                    error("desc does not resolve to string");
                end;
            end;
            v36.TaskBarsToProgDescs[v49] = v48.ProgressDescription;
            v49.Description.Text = v10(l_Description_0);
            v49.Description.TextScaled = false;
            v49.Description:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 359 ]]
                -- upvalues: v49 (copy)
                v49.Description.TextScaled = not v49.Description.TextFits;
            end);
            v49.Size = UDim2.new(0.9, 0, v40, 0);
            local v51 = l_TitleBarBG_0 + v41 + (v40 + v41) * (v47 - 1);
            v49.Position = UDim2.new(0.04999999999999999, 0, v51, 0);
            table.insert(v36.TaskBars, v49);
        end;
        if v43 then
            v36.Obj.BackgroundColor3 = v43.BackgroundColor;
            v36.Obj.TitleBarBG.BackgroundColor3 = v43.TitleBarColor;
            v36.Obj.TitleBarBG.BackgroundTransparency = v43.TitleBarTransparency or 0;
            if v43.TextColor then
                v36.Obj.TitleBarBG.TitleBar.TextColor3 = v43.TextColor;
            end;
            if v43.TextStroke then
                local l_TitleStroke_0 = v36.Obj.TitleBarBG.TitleBar.TitleStroke;
                l_TitleStroke_0.Color = v43.TextStroke;
                l_TitleStroke_0.Transparency = 0;
            end;
        end;
        return v36;
    end;
end;
local function v70(v54, v55, v56, v57, v58, _, v60, v61, v62) --[[ Line: 413 ]] --[[ Name: updateQuestTaskBar ]]
    -- upvalues: v29 (ref), v6 (copy), v1 (copy), v3 (copy), v10 (copy)
    if not v61 and v55[1] == v56[1] and v55[2] == v56[2] and v55[3] == v56[3] then
        return false;
    else
        local v63 = v55[1];
        local v64 = math.floor(v55[2]);
        local v65 = v55[3];
        local v66 = UDim2.new(v63, 0, 1, 0);
        if v60 or not v29 or not v29.IsOpen or not v54.FillBar.Parent then
            v54.FillBar.Size = v66;
        else
            v54.FillBar:TweenSize(v66, "Out", "Quad", 0.4, true);
        end;
        local v67 = nil;
        if v64 < v65 then
            v67 = if v62.TaskBarsToProgDescs[v54] then v62.TaskBarsToProgDescs[v54](v64, v65) else v6("" .. v64) .. "/" .. v6("" .. v65);
        else
            v67 = v58;
            if not v54.FillBar:FindFirstChild("BarColorChange") then
                script.BarColorChange:Clone().Parent = v54.FillBar;
            end;
        end;
        local v68 = nil;
        v68 = v57.Description;
        if v68 == nil then
            v68 = v1.GetTaskDescription(v3:Get(), v57);
        end;
        if type(v68) ~= "string" then
            v68 = v68(v3:Get());
        end;
        v68 = (if string.len(v68) < 42 then v68 .. "\n" else v68 .. " ") .. v67;
        local v69 = v10(v68);
        v54.Description.Text = v69;
        v54.Description.TextScaled = string.len(v69) > 80;
        return true;
    end;
end;
local function v87(v71, v72, v73) --[[ Line: 525 ]] --[[ Name: questBoxUpdateProgress ]]
    -- upvalues: v5 (copy), v3 (copy), v70 (copy)
    local l_Quest_0 = v71.Quest;
    local v75 = true;
    local v76 = nil;
    local v77 = v5.Get(l_Quest_0.NPC);
    v76 = if not v71.GroupQuest and v77 then "Complete! Talk to " .. (v77.DisplayName or v77.Name) .. "." else "Complete!";
    for v78, _ in ipairs(v71.TaskBars) do
        if v72[v78][1] < 1 then
            v75 = false;
            v76 = "Complete!";
            break;
        end;
    end;
    local v80 = v71.LastCompleteMsg ~= v76;
    if v80 then
        v71.LastCompleteMsg = v76;
    end;
    local l_TaskBarProgs_0 = v71.TaskBarProgs;
    local l_Tasks_1 = l_Quest_0.Tasks;
    if type(l_Tasks_1) == "function" then
        l_Tasks_1 = l_Tasks_1(v3:Get());
    end;
    for v83, v84 in ipairs(v71.TaskBars) do
        local v85 = v72[v83];
        local v86 = l_TaskBarProgs_0[v83] or {};
        if v70(v84, v85, v86, l_Tasks_1[v83], v76, l_Quest_0, v73, v80, v71) then
            l_TaskBarProgs_0[v83] = v85;
        end;
    end;
end;
local v88 = nil;
v0.StartGroupQuest = function(v89) --[[ Line: 605 ]] --[[ Name: StartGroupQuest ]]
    -- upvalues: v0 (copy)
    v0.Alert();
    v0.UpdateGroupQuest(v89);
end;
v0.UpdateGroupQuest = function(v90) --[[ Line: 619 ]] --[[ Name: UpdateGroupQuest ]]
    -- upvalues: v88 (ref), v0 (copy)
    v88 = v90;
    v0.Update();
end;
v0.EndGroupQuest = function() --[[ Line: 627 ]] --[[ Name: EndGroupQuest ]]
    -- upvalues: v88 (ref), v0 (copy)
    v88 = nil;
    v0.Update();
end;
local function v127(v91) --[[ Line: 643 ]] --[[ Name: createInstance ]]
    -- upvalues: v3 (copy), v28 (ref), v2 (copy), v27 (copy), v31 (ref), v1 (copy), v87 (copy), v53 (copy), v29 (ref), v30 (ref)
    local _ = v3.WaitUntilLoad();
    v28 = v28 + 1;
    local l_v28_0 = v28;
    local l_RowSize_0 = v91.RowSize;
    local _ = l_RowSize_0.Y.Scale * 1.05;
    local v96 = {};
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.BackgroundTransparency = 1;
    l_Frame_2.BorderSizePixel = 0;
    l_Frame_2.Size = l_RowSize_0;
    local l_TextLabel_2 = Instance.new("TextLabel");
    l_TextLabel_2.Name = "EmptyMessage";
    l_TextLabel_2.Size = v2:GetDefaultRowSize();
    l_TextLabel_2.BackgroundTransparency = 1;
    l_TextLabel_2.BorderSizePixel = 0;
    l_TextLabel_2.TextSize = 34 * v27.GetTileScale();
    l_TextLabel_2.Font = "Highway";
    l_TextLabel_2.TextTransparency = 0.5;
    l_TextLabel_2.Text = "(No quests)";
    l_TextLabel_2.Parent = l_Frame_2;
    v31 = -1;
    local function v126(v99) --[[ Line: 681 ]] --[[ Name: instanceUpdate ]]
        -- upvalues: l_v28_0 (copy), v28 (ref), v91 (copy), v31 (ref), v3 (ref), v96 (ref), v1 (ref), v87 (ref), v53 (ref), l_Frame_2 (copy), l_RowSize_0 (copy), v29 (ref)
        if l_v28_0 ~= v28 or not v91.IsOpen then
            return;
        else
            v31 = tick();
            local _ = v3:Get();
            local v101 = {};
            local v102 = v3:Get();
            for _, v104 in ipairs(v96) do
                if v104.GroupQuest then
                    table.insert(v101, v104);
                else
                    local v105 = v1:Progress(v104.Quest.Name, v102);
                    if v105 == nil then
                        v104.Obj:Destroy();
                    else
                        v87(v104, v105, v99);
                        table.insert(v101, v104);
                    end;
                end;
            end;
            local v106 = {};
            for _, v108 in ipairs(v102.Quests.Active) do
                local v109 = false;
                for _, v111 in ipairs(v101) do
                    if not v111.GroupQuest and v111.Quest.Name == v108.Name then
                        v109 = true;
                        break;
                    end;
                end;
                if not v109 then
                    local l_Name_0 = v108.Name;
                    local v113 = v53(l_Name_0);
                    if v113 then
                        v113.Obj.Parent = l_Frame_2;
                        v113.Obj.Size = UDim2.new(0, l_RowSize_0.X.Offset, 0, l_RowSize_0.Y.Offset * v113.Height);
                        local v114 = v1:Progress(l_Name_0, v102);
                        v87(v113, v114, true);
                        table.insert(v106, v113);
                    end;
                end;
            end;
            v96 = v101;
            for _, v116 in ipairs(v106) do
                table.insert(v96, v116);
            end;
            local v117 = UDim2.new(0, 0, 0, 0);
            local v118 = l_RowSize_0.Y.Offset * 0.25;
            for _, v120 in ipairs(v96) do
                v117 = v117 + UDim2.new(0, 0, 0, v120.Obj.Size.Y.Offset + v118);
            end;
            local v121 = v117 + UDim2.new(0, 0, 0, v118);
            local function v123(v122) --[[ Line: 780 ]] --[[ Name: pushQB ]]
                -- upvalues: v117 (ref), v99 (copy), v29 (ref)
                v117 = v117 - (UDim2.new(0, 0, 0.25, 0) + UDim2.new(0, 0, 0, v122.Obj.Size.Y.Offset));
                if v99 or not v29 or not v29.IsOpen then
                    v122.Obj.Position = v117;
                    return;
                else
                    v122.Obj:TweenPosition(v117, "Out", "Elastic", 0.7, true);
                    return;
                end;
            end;
            for _, v125 in ipairs(v96) do
                v123(v125);
            end;
            v91.ForceContentCanvasSize(v121);
            return;
        end;
    end;
    v30 = v126;
    v126(true);
    return l_Frame_2;
end;
v0.Create = function() --[[ Line: 835 ]] --[[ Name: Create ]]
    -- upvalues: v2 (copy), l_Value_0 (copy), v127 (copy), v3 (copy), v0 (copy), v29 (ref)
    local v128 = v2.Make("Quests", l_Value_0);
    v128.HasTab = true;
    v128.Decal = script:WaitForChild("Icon").Texture;
    v128.BackgroundTransparency = 0.2;
    v128.RowSize = UDim2.new(0, v128.RowSize.X.Offset, 0, v128.RowSize.Y.Offset * 0.5);
    v128.PreserveScrollPosition = true;
    v128.AddRow(function() --[[ Line: 847 ]]
        -- upvalues: v127 (ref), v128 (copy)
        return (v127(v128));
    end);
    v3:OnFullReset(function() --[[ Line: 849 ]]
        -- upvalues: v0 (ref)
        v0.Update(true);
    end);
    v29 = v128;
    return v128;
end;
local v129 = {};
local v130 = -1;
v0.AlertCompletions = function() --[[ Line: 869 ]] --[[ Name: AlertCompletions ]]
    -- upvalues: v3 (copy), v1 (copy), v129 (copy), v130 (ref)
    local v131 = v3.WaitUntilLoad();
    local _ = {};
    for _, v134 in ipairs(v131.Quests.Active) do
        local l_Name_1 = v134.Name;
        local v136 = v1:Get(l_Name_1);
        if v136 then
            local v137 = nil;
            v137 = if v136.DisplayName then v136.DisplayName else l_Name_1;
            if type(v137) == "function" then
                v137 = v137(v131);
            end;
            if not v129[l_Name_1] and not v136.Hidden and (not v136.Expiration or require(game.ReplicatedStorage.OsTime)() < v136.Expiration) then
                local v138 = v1:Progress(l_Name_1, v131);
                local v139 = true;
                local l_Tasks_2 = v136.Tasks;
                if type(l_Tasks_2) == "function" then
                    l_Tasks_2 = l_Tasks_2(v131);
                end;
                for v141, _ in ipairs(l_Tasks_2) do
                    if v138[v141][1] < 1 then
                        v139 = false;
                        break;
                    end;
                end;
                if v139 then
                    local v143 = require(game.ReplicatedStorage.AlertBoxes);
                    local v144 = require(game.ReplicatedStorage.NPCs).Get(v136.NPC);
                    local _ = nil;
                    v143:Push(if v136.TurnInMessage then "\226\156\133 " .. v136.TurnInMessage else if not v136.Pool and v144 then "\226\156\133 \"" .. v137 .. "\" is ready for " .. (v144.DisplayName or v144.Name) .. "!" else "\226\156\133 \"" .. v137 .. "\" is ready to turn in!", nil);
                    if tick() - v130 > 0.3 then
                        v130 = tick();
                        script.Ding:Play();
                    end;
                    v129[l_Name_1] = true;
                end;
            end;
        end;
    end;
end;
v0.Update = function(v146) --[[ Line: 973 ]] --[[ Name: Update ]]
    -- upvalues: v30 (ref), v32 (ref), v31 (ref)
    require(game.ReplicatedStorage.Gui.RoboBearGui).UpdateInfoBox(v146);
    if not v30 then
        return;
    elseif v146 then
        v30(true);
        return;
    elseif v32 then
        return;
    else
        local v147 = tick() - v31;
        if v147 >= 0.25 then
            v30();
            return;
        else
            local v148 = 0.25 - v147;
            v32 = true;
            local l_v30_0 = v30;
            spawn(function() --[[ Line: 1005 ]]
                -- upvalues: v148 (copy), l_v30_0 (copy), v30 (ref), v32 (ref)
                wait(v148);
                if l_v30_0 == v30 then
                    v30();
                    v32 = nil;
                end;
            end);
            return;
        end;
    end;
end;
v0.Alert = function() --[[ Line: 1027 ]] --[[ Name: Alert ]]
    -- upvalues: v29 (ref)
    if v29 then
        v29.Alert();
    end;
end;
return v0;
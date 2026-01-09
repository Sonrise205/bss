local v0 = {};
local v1 = require(game.ReplicatedStorage.Buffs);
local _ = require(game.ReplicatedStorage.Accessories);
local _ = require(game.ReplicatedStorage.Amulets);
local v4 = require(game.ReplicatedStorage.Events);
local v5 = require(game.ReplicatedStorage.Gui.MouseoverBox);
local v6 = require(game.ReplicatedStorage.ScreenInfo);
local v7 = require(game.ReplicatedStorage.OsTime);
local v8 = v6.GetTileScale();
local v9 = 38 * v8;
local v10 = 4 * v8;
local v11 = 20 * v8;
local v12 = UDim2.new(0, v9, 0, v9);
local v13 = UDim2.new(0, v9 + v10, 0, 0);
local v14 = UDim2.new(0, v9 / 2, 0, v9 / 2);
local l_Frame_0 = Instance.new("Frame");
l_Frame_0.Name = "BuffDisplay";
l_Frame_0.BackgroundTransparency = 1;
l_Frame_0.BorderSizePixel = 0;
l_Frame_0.Position = UDim2.new(0, v10, 1, -(v9 + v10));
local v20 = (function() --[[ Line: 68 ]] --[[ Name: makeProtoIcon ]]
    -- upvalues: v12 (copy), v14 (copy), v11 (copy)
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "BuffIcon";
    l_Frame_1.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    l_Frame_1.BackgroundTransparency = 0.5;
    l_Frame_1.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_1.Size = v12;
    l_Frame_1.Position = v14;
    l_Frame_1.BorderSizePixel = 0;
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.Name = "Bar";
    l_Frame_2.BackgroundColor3 = Color3.fromRGB(0, 255, 0);
    l_Frame_2.BackgroundTransparency = 0;
    l_Frame_2.AnchorPoint = Vector2.new(0.5, 1);
    l_Frame_2.Position = UDim2.new(0.5, 0, 1, 0);
    l_Frame_2.Parent = l_Frame_1;
    l_Frame_2.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_2.BorderSizePixel = 0;
    local l_ImageButton_0 = Instance.new("ImageButton");
    l_ImageButton_0.Name = "Icon";
    l_ImageButton_0.Parent = l_Frame_1;
    l_ImageButton_0.BackgroundTransparency = 1;
    l_ImageButton_0.ImageTransparency = 0;
    l_ImageButton_0.Size = UDim2.new(1, 0, 1, 0);
    l_ImageButton_0.ImageTransparency = 0.1;
    l_ImageButton_0.BorderSizePixel = 0;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "Combo";
    l_TextLabel_0.Text = "";
    l_TextLabel_0.AnchorPoint = Vector2.new(1, 1);
    l_TextLabel_0.TextSize = v11;
    l_TextLabel_0.Size = UDim2.new(1, 0, 0.2, 0);
    l_TextLabel_0.Position = UDim2.new(0.96, 0, 1, 0);
    l_TextLabel_0.Parent = l_Frame_1;
    l_TextLabel_0.TextXAlignment = Enum.TextXAlignment.Right;
    l_TextLabel_0.TextYAlignment = Enum.TextYAlignment.Bottom;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.Font = "Highway";
    l_TextLabel_0.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    l_TextLabel_0.TextStrokeTransparency = 0;
    return l_Frame_1;
end)();
local v21 = {};
local function _() --[[ Line: 133 ]] --[[ Name: makeObj ]]
    -- upvalues: v20 (copy)
    return v20:Clone();
end;
local function _(v23) --[[ Line: 138 ]] --[[ Name: jiggleIcon ]]
    -- upvalues: v9 (copy), v12 (copy)
    v23.Obj.Size = UDim2.new(0, v9 * 0.25, 0, v9 * 0.25);
    v23.Obj:TweenSize(v12, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
end;
local function v37(v25, v26, v27, v28, v29) --[[ Line: 152 ]] --[[ Name: makeIcon ]]
    -- upvalues: v20 (copy), l_Frame_0 (copy), v1 (copy), v5 (copy)
    if not v25 then
        return nil;
    else
        if v28 == nil then
            v28 = 1;
        end;
        local v30 = v20:Clone();
        v30.Parent = l_Frame_0;
        v30.Icon.Image = v25.Icon;
        if v25.IconColor then
            v30.Icon.ImageColor3 = v25.IconColor;
        end;
        if v25.BackgroundTransparency then
            v30.BackgroundTransparency = v25.BackgroundTransparency;
            v30.Bar.BackgroundTransparency = v25.BackgroundTransparency;
        end;
        local v31 = {
            Buff = v25.Name, 
            Obj = v30, 
            Dur = v27, 
            Combo = v28, 
            ComboStartAt2 = v25.ComboStartAt2, 
            Start = v26
        };
        v30.BackgroundColor3 = v25.Color:lerp(Color3.new(0, 0, 0), 0.5);
        v30.Bar.BackgroundColor3 = v25.Color;
        local function v36() --[[ Line: 192 ]]
            -- upvalues: v30 (copy), v1 (ref), v25 (copy), v31 (copy), v29 (copy)
            local l_Bar_0 = v30:FindFirstChild("Bar");
            if not l_Bar_0 then
                return nil;
            else
                local v33 = v1.GetDesc(v25.Name, v31.Combo, nil, v29);
                if v25.Dur then
                    local l_Scale_0 = l_Bar_0.Size.Y.Scale;
                    local v35 = v31.Dur * l_Scale_0;
                    v33 = v33 .. "\n" .. require(game.ReplicatedStorage.TimeString)(v35);
                end;
                return v33;
            end;
        end;
        v5.Register(v30, v36);
        return v31;
    end;
end;
local function v42(v38) --[[ Line: 223 ]] --[[ Name: buffNameToIcons ]]
    -- upvalues: v21 (ref)
    local v39 = {};
    for _, v41 in ipairs(v21) do
        if v41.Buff == v38 then
            table.insert(v39, v41);
        end;
    end;
    if #v39 == 0 then
        v39 = nil;
    end;
    return v39;
end;
local function _(v43) --[[ Line: 235 ]] --[[ Name: buffToIcons ]]
    -- upvalues: v42 (copy)
    return (v42(v43.Name));
end;
local function v48() --[[ Line: 240 ]] --[[ Name: arrangeIcons ]]
    -- upvalues: v14 (copy), v21 (ref), v13 (copy)
    local l_v14_0 = v14;
    for _, v47 in ipairs(v21) do
        v47.Obj:TweenPosition(l_v14_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.4, true);
        l_v14_0 = l_v14_0 + v13;
    end;
end;
local function v53(v49) --[[ Line: 262 ]] --[[ Name: removeIcon ]]
    -- upvalues: v21 (ref), v48 (copy)
    local v50 = nil;
    for v51, v52 in ipairs(v21) do
        if v52 == v49 then
            v50 = v51;
            break;
        end;
    end;
    if v50 == nil then
        return;
    else
        table.remove(v21, v50);
        if v49.Obj then
            v49.Obj:Destroy();
        end;
        v48();
        return;
    end;
end;
local function v56() --[[ Line: 284 ]] --[[ Name: removeAllIcons ]]
    -- upvalues: v21 (ref)
    for _, v55 in ipairs(v21) do
        if v55.Obj then
            v55.Obj:Destroy();
        end;
    end;
    v21 = {};
end;
local function v62() --[[ Line: 294 ]] --[[ Name: removeLostOnDeathIcons ]]
    -- upvalues: v21 (ref), v1 (copy), v53 (copy)
    local v57 = {};
    for _, v59 in ipairs(v21) do
        if v1.Get(v59.Buff).LostOnDeath then
            table.insert(v57, v59);
        end;
    end;
    for _, v61 in ipairs(v57) do
        v53(v61);
    end;
end;
local function _(v63) --[[ Line: 313 ]] --[[ Name: addIcon ]]
    -- upvalues: v21 (ref), v14 (copy), v13 (copy), v48 (copy)
    local v64 = #v21;
    v63.Obj.Position = v14 + UDim2.new(0, v13.X.Offset * v64, 0, v13.Y.Offset * v64);
    table.insert(v21, v63);
    v48();
end;
local function v75(v66) --[[ Line: 326 ]] --[[ Name: updateIcon ]]
    -- upvalues: v11 (copy), v9 (copy), v12 (copy), v7 (copy), v53 (copy)
    if v66.Combo then
        local l_Combo_0 = v66.Combo;
        if v66.ComboStartAt2 then
            l_Combo_0 = l_Combo_0 + 1;
        end;
        if l_Combo_0 > 1 then
            v66.Obj.Combo.Text = "x" .. l_Combo_0;
            if l_Combo_0 >= 100 then
                v66.Obj.Combo.TextSize = v11 * 0.75;
            else
                v66.Obj.Combo.TextSize = v11;
            end;
        else
            v66.Obj.Combo.Text = "";
            v66.Obj.Combo.TextSize = v11;
        end;
    else
        v66.Obj.Combo.Text = "";
    end;
    v66.Obj.Size = UDim2.new(0, v9 * 0.25, 0, v9 * 0.25);
    v66.Obj:TweenSize(v12, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
    local l_Bar_1 = v66.Obj:FindFirstChild("Bar");
    local l_Dur_0 = v66.Dur;
    if l_Dur_0 == nil then
        l_Bar_1:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, 0, true);
        return;
    else
        local v70 = v7();
        local l_Start_0 = v66.Start;
        if l_Start_0 == nil then
            l_Start_0 = v70;
        end;
        local v72 = l_Dur_0 - (v70 - l_Start_0);
        local v73 = v72 / v66.Dur;
        l_Bar_1.Size = UDim2.new(1, 0, v73, 0);
        l_Bar_1:TweenSize(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, v72, true, function(v74) --[[ Line: 397 ]]
            -- upvalues: v53 (ref), v66 (copy)
            if v74 ~= Enum.TweenStatus.Completed then
                return;
            else
                v53(v66);
                return;
            end;
        end);
        return;
    end;
end;
local function _(v76, v77, v78, v79, v80) --[[ Line: 409 ]] --[[ Name: addNewIcon ]]
    -- upvalues: v7 (copy), v37 (copy), v21 (ref), v14 (copy), v13 (copy), v48 (copy), v75 (copy)
    if v77 == nil then
        v77 = v7();
    end;
    local v81 = v37(v76, v77, v78, v79, v80);
    local v82 = #v21;
    v81.Obj.Position = v14 + UDim2.new(0, v13.X.Offset * v82, 0, v13.Y.Offset * v82);
    table.insert(v21, v81);
    v48();
    v75(v81);
end;
local function v104(v84, v85, v86, v87, v88) --[[ Line: 418 ]] --[[ Name: initBuff ]]
    -- upvalues: v1 (copy), v7 (copy), v37 (copy), v21 (ref), v14 (copy), v13 (copy), v48 (copy), v75 (copy), v0 (copy), v42 (copy)
    local v89 = v1.Clone(v84);
    if v89 == nil then
        return;
    else
        if not v86 then
            v86 = v89.Dur;
        end;
        if v89.Stack == "Parallel" then
            local l_v85_0 = v85;
            local l_v86_0 = v86;
            local l_v87_0 = v87;
            if l_v85_0 == nil then
                l_v85_0 = v7();
            end;
            local v93 = v37(v89, l_v85_0, l_v86_0, l_v87_0, v88);
            local v94 = #v21;
            v93.Obj.Position = v14 + UDim2.new(0, v13.X.Offset * v94, 0, v13.Y.Offset * v94);
            table.insert(v21, v93);
            v48();
            v75(v93);
            return;
        else
            local v95 = nil;
            if v88 then
                v0.RemoveByName(v84);
            else
                v95 = v42(v89.Name);
            end;
            if v95 == nil then
                local l_v85_1 = v85;
                local l_v86_1 = v86;
                local l_v87_1 = v87;
                if l_v85_1 == nil then
                    l_v85_1 = v7();
                end;
                local v99 = v37(v89, l_v85_1, l_v86_1, l_v87_1, v88);
                local v100 = #v21;
                v99.Obj.Position = v14 + UDim2.new(0, v13.X.Offset * v100, 0, v13.Y.Offset * v100);
                table.insert(v21, v99);
                v48();
                v75(v99);
                return;
            else
                for _, v102 in ipairs(v95) do
                    if v85 then
                        v102.Start = v85;
                    end;
                    if v89.Stack == "Extend" then
                        local v103 = v102.Dur + v89.Dur;
                        if v89.MaxDur then
                            v103 = math.min(v103, v89.MaxDur);
                        end;
                        v102.Dur = v103;
                    else
                        v102.Dur = v86;
                        if v89.Stack == "Combo" then
                            if v87 == nil then
                                v87 = (v102.Combo or 1) + 1;
                            end;
                            v102.Combo = v87;
                            if v89.MaxCombo and v102.Combo > v89.MaxCombo then
                                v102.Combo = v89.MaxCombo;
                            end;
                        end;
                    end;
                    v75(v102);
                end;
                return;
            end;
        end;
    end;
end;
v0.RemoveByName = function(v105) --[[ Line: 509 ]] --[[ Name: RemoveByName ]]
    -- upvalues: v42 (copy), v53 (copy)
    local v106 = v42(v105);
    if v106 then
        for _, v108 in ipairs(v106) do
            v53(v108);
        end;
    end;
end;
v0.ChangeCombo = function(v109, v110) --[[ Line: 518 ]] --[[ Name: ChangeCombo ]]
    -- upvalues: v42 (copy), v75 (copy)
    local v111 = v42(v109);
    if v111 then
        for _, v113 in ipairs(v111) do
            v113.Combo = v110;
            v75(v113);
        end;
    end;
end;
v0.ChangeStartTime = function(v114, v115) --[[ Line: 530 ]] --[[ Name: ChangeStartTime ]]
    -- upvalues: v42 (copy), v75 (copy)
    print("BuffDisplay.ChangeStartTime 1 for buff " .. v114);
    local v116 = v42(v114);
    if v116 then
        for _, v118 in ipairs(v116) do
            print("changed icon start time to " .. v115);
            v118.Start = v115;
            v75(v118);
        end;
    end;
end;
v0.Init = function() --[[ Line: 552 ]] --[[ Name: Init ]]
    -- upvalues: l_Frame_0 (copy), v4 (copy), v1 (copy), v7 (copy), v104 (copy), v56 (copy), v62 (copy), v0 (copy)
    l_Frame_0.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
    v4.ClientListen("ServerBuffEvent", function(v119, v120, v121, v122, v123, v124) --[[ Line: 566 ]]
        -- upvalues: v1 (ref), v7 (ref), v104 (ref), v56 (ref), v62 (ref), v0 (ref)
        if v119 == "Apply" or v119 == "Continue" then
            local v125 = v1.Get(v120);
            if v125 == nil then
                return;
            elseif v125.Hidden then
                return;
            else
                if not v122 then
                    v122 = v125.Dur;
                end;
                local v126 = v7();
                if v122 then
                    v126 = v126 - v121 * v122;
                end;
                v104(v120, v126, v122, v123, v124);
                return;
            end;
        elseif v119 == "RemoveAll" then
            v56();
            return;
        elseif v119 == "RemoveLostOnDeath" then
            v62();
            return;
        elseif v119 == "Remove" then
            v0.RemoveByName(v120);
            return;
        elseif v119 == "ChangeCombo" then
            v0.ChangeCombo(v120, v123);
            return;
        elseif v119 == "ChangeStartTime" then
            print("action is change start time");
            v0.ChangeStartTime(v120, v121);
            return;
        else
            return;
        end;
    end);
end;
return v0;
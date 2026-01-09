local v0 = {};
local v1 = require(game.ReplicatedStorage.BeeTypes);
local v2 = require(game.ReplicatedStorage.BeeAbilityDefs)();
local _ = require(game.ReplicatedStorage.Menus);
local l_BeeTypeInfoBox_0 = script:WaitForChild("BeeTypeInfoBox");
local _ = l_BeeTypeInfoBox_0.Speed;
local l_Gathering_0 = l_BeeTypeInfoBox_0.Gathering;
local v7 = Vector2.new(308, 20);
l_Gathering_0.Size = UDim2.new(0, v7.X, 0, v7.Y);
local v8 = v7.Y * 0.3333333333333333;
local v9 = v7.Y + v8;
v0.GetBarPad = function() --[[ Line: 29 ]] --[[ Name: GetBarPad ]]
    -- upvalues: v8 (copy)
    return v8;
end;
local l_AbilitiesTitle_0 = l_BeeTypeInfoBox_0.AbilitiesTitle;
l_AbilitiesTitle_0.Size = UDim2.new(0, v7.X * 0.5, 0, v7.Y * 1.25);
local _ = l_AbilitiesTitle_0.Size.Y.Offset;
local _ = l_Gathering_0.TextColor3;
local function v18(v13, v14, v15, v16) --[[ Line: 42 ]] --[[ Name: makeLabel ]]
    -- upvalues: v8 (copy), v7 (copy)
    if not v15 then
        v15 = 1;
    end;
    if not v16 then
        v16 = 1;
    end;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Font = "Highway";
    l_TextLabel_0.TextColor3 = Color3.fromRGB(27, 42, 53);
    l_TextLabel_0.TextSize = 18;
    l_TextLabel_0.TextStrokeTransparency = 1;
    l_TextLabel_0.TextWrapped = true;
    l_TextLabel_0.Size = UDim2.new(v14, -v8 * (2 * v15), 0, v7.Y * v16);
    l_TextLabel_0.Name = v13;
    l_TextLabel_0.TextXAlignment = "Left";
    l_TextLabel_0.BackgroundColor3 = Color3.new(1, 1, 1);
    l_TextLabel_0.BackgroundTransparency = 0.5;
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.Text = " " .. v13 .. ":";
    return l_TextLabel_0;
end;
v0.MakeStatsBox = function() --[[ Line: 66 ]] --[[ Name: MakeStatsBox ]]
    -- upvalues: v7 (copy), v9 (copy), v8 (copy)
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "Stat Box";
    l_Frame_0.BackgroundColor3 = Color3.new(0, 255, 0);
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.BorderSizePixel = 0;
    l_Frame_0.Size = UDim2.new(0, v7.X, 0, v9 * 8.75 - v8);
    local v20 = 0;
    local function v25(v21, v22, v23) --[[ Line: 80 ]] --[[ Name: appendStat ]]
        -- upvalues: l_Frame_0 (copy), v8 (ref), v7 (ref), v9 (ref), v20 (ref)
        local l_TextLabel_1 = Instance.new("TextLabel");
        l_TextLabel_1.Font = "Highway";
        l_TextLabel_1.TextColor3 = Color3.fromRGB(27, 42, 53);
        l_TextLabel_1.TextSize = 18;
        l_TextLabel_1.TextStrokeTransparency = 1;
        l_TextLabel_1.TextWrapped = true;
        l_TextLabel_1.Parent = l_Frame_0;
        if not v23 then
            v23 = 1;
        end;
        l_TextLabel_1.Size = UDim2.new(v22, -v8 * 2, 0, v7.Y * v23);
        l_TextLabel_1.Name = v21;
        l_TextLabel_1.Position = UDim2.new(1 - v22, v8, 0, v9 * v20);
        l_TextLabel_1.TextXAlignment = "Left";
        l_TextLabel_1.BackgroundColor3 = Color3.new(1, 1, 1);
        l_TextLabel_1.BackgroundTransparency = 0.5;
        l_TextLabel_1.BorderSizePixel = 0;
        l_TextLabel_1.Text = " " .. v21 .. ":";
        v20 = v20 + 1;
    end;
    v25("Rarity", 0.3333333333333333);
    v25("Color", 0.3333333333333333);
    v25("Energy", 0.3333333333333333);
    v25("Speed", 0.3333333333333333);
    v25("Attack", 0.3333333333333333);
    v25("Gathering", 1);
    v25("Honeymaking", 1);
    v25("GiftedHiveBonus", 1, 2);
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "BeeImageBG";
    l_Frame_1.Parent = l_Frame_0;
    l_Frame_1.BackgroundColor3 = Color3.new(0, 0, 0);
    l_Frame_1.BorderSizePixel = 0;
    l_Frame_1.BackgroundTransparency = 0.6;
    l_Frame_1.Size = UDim2.new(1 - (0.3333333333333333 + v8 / v7.X), v8, 0, v9 * 5 - v8);
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.Name = "BeeImage";
    l_ImageLabel_0.Parent = l_Frame_1;
    l_ImageLabel_0.AnchorPoint = Vector2.new(0.5, 0.5);
    l_ImageLabel_0.BackgroundColor3 = Color3.new(0, 0, 0);
    l_ImageLabel_0.BorderSizePixel = 0;
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.Size = UDim2.new(0.9, 0, 1, 0);
    l_ImageLabel_0.Position = UDim2.new(0.5, 0, 0.5, 0);
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_Frame_0);
    return l_Frame_0;
end;
local v28 = v18("name", 1, 1, 4);
v28.BackgroundColor3 = Color3.new(1, 1, 1);
v28.BackgroundTransparency = 0.5;
v28.TextXAlignment = "Center";
v28.TextSize = 15;
v28.Font = "ArialBold";
v28.RichText = true;
local v29 = v18("name", 1, 1, 1);
v29.BackgroundColor3 = Color3.new(1, 1, 1);
v29.BackgroundTransparency = 0.5;
v29.TextXAlignment = "Center";
v29.TextSize = 15;
v29.Font = "ArialBold";
v0.MakeAbilitiesBox = function(v30, v31) --[[ Line: 158 ]] --[[ Name: MakeAbilitiesBox ]]
    -- upvalues: v1 (copy), v2 (copy), v28 (copy), v8 (copy), v7 (copy)
    local l_v1_Stat_0 = v1:GetStat(v30, "Abilities");
    local v33 = v1:GetStat(v30, "PassiveAbilityDescriptions") or {};
    local v34 = 0;
    for _, v36 in ipairs(l_v1_Stat_0) do
        local v37 = v36[1];
        local _ = v36[2];
        if not v2[v37].HideInfo then
            v34 = v34 + 1;
        end;
    end;
    local _ = v34 + #v33;
    local l_Offset_1 = v28.Size.Y.Offset;
    local v41 = 0;
    local v42 = {};
    local function v48(v43, v44, v45) --[[ Line: 200 ]] --[[ Name: pushRowDef ]]
        -- upvalues: l_Offset_1 (copy), v41 (ref), v42 (copy)
        local v46 = {
            Text = v43, 
            TextTrans = v44 or 0
        };
        if not v45 then
            local v47 = string.len(v43);
            if v47 > 175 then
                v45 = l_Offset_1 + (v47 - 175) / 175 * l_Offset_1 + l_Offset_1 * 0.2;
                if l_Offset_1 * 8 < v45 then
                    v45 = l_Offset_1 * 8;
                end;
            else
                v45 = l_Offset_1;
            end;
        end;
        v46.Height = v45;
        v41 = v41 + v45;
        table.insert(v42, v46);
    end;
    local l_v1_Stat_1 = v1:GetStat(v30, "BonusesDesc");
    if l_v1_Stat_1:len() > 0 then
        v48(l_v1_Stat_1);
    end;
    for _, v51 in ipairs(l_v1_Stat_0) do
        local v52 = v51[1];
        local v53 = v51[2];
        local v54 = v51[3];
        if v54 == nil then
            v54 = false;
        end;
        local v55 = v2[v52];
        if not v55 then
            error("no ability named " .. v52);
        end;
        if not v55.HideInfo then
            local l_Description_0 = v2[v52].Description;
            local v57 = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ ";
            if v54 then
                v57 = v57 .. "\226\173\144 Gifted Ability: ";
            end;
            v57 = v57 .. v52;
            if v53 > 1 then
                v57 = v57 .. " (Lvl " .. v53 .. "+)";
            end;
            v48(v57 .. " ]</font></stroke>\n" .. l_Description_0);
        end;
    end;
    for _, v59 in ipairs(v33) do
        v48(v59);
    end;
    if #v42 == 0 then
        v48("No Abilities", 0.5, l_Offset_1 * 0.75);
    end;
    local v60 = #v42;
    local _ = v8 + v28.Size.Y.Offset;
    local v62 = 0 + v8 * v60 + v41 + v8;
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.Name = "Abilities Box";
    l_Frame_2.BackgroundTransparency = 1;
    l_Frame_2.BorderSizePixel = 0;
    l_Frame_2.Size = UDim2.new(0, v7.X, 0, v62);
    l_Frame_2.Position = UDim2.new(0, 308 - v7.X / 2, 0, 0);
    local l_Frame_3 = Instance.new("Frame");
    l_Frame_3.Parent = l_Frame_2;
    l_Frame_3.BackgroundColor3 = v31;
    l_Frame_3.BackgroundTransparency = 0.25;
    l_Frame_3.BorderSizePixel = 0;
    l_Frame_3.Size = UDim2.new(0, v7.X - 2 * v8, 0, v62);
    l_Frame_3.Position = UDim2.new(0, v8, 0, 0);
    local v65 = 0 + v8;
    for _, v67 in ipairs(v42) do
        local v68 = v28:Clone();
        v68.TextTransparency = v67.TextTrans;
        v68.Text = v67.Text;
        v68.RichText = true;
        local l_v65_0 = v65;
        v65 = v65 + v8 + v67.Height;
        v68.Position = UDim2.new(0, 0, 0, l_v65_0);
        v68.Size = UDim2.new(1, 0, 0, v67.Height);
        v68.Parent = l_Frame_3;
    end;
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_Frame_2);
    return l_Frame_2;
end;
return v0;
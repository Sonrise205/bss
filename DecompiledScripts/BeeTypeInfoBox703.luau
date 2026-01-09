local v0 = {};
local v1 = require(game.ReplicatedStorage.BeeTypes);
local v2 = require(game.ReplicatedStorage.Menus);
local l_v1_RarityColors_0 = v1:GetRarityColors();
local v4 = "Basic";
local v5 = Color3.fromRGB(255, 237, 77);
local v6 = require(game.ReplicatedStorage.Gui.BeeTypeStatsBox);
local v7 = v6.MakeStatsBox();
local l_TextColor3_0 = v7.Speed.TextColor3;
v0.Create = function() --[[ Line: 43 ]] --[[ Name: Create ]]
    -- upvalues: v2 (copy), v5 (copy), v6 (copy), v4 (ref), v7 (copy)
    local v9 = v2.Make("BeeTypeInfo", v5);
    v9.RowPadY = v6.GetBarPad();
    v9.RowsUnsized = true;
    v9.ForceVerticalScrollBarVisible = true;
    v9.AddRow(function() --[[ Line: 50 ]]
        -- upvalues: v4 (ref), v5 (ref)
        return {
            TitleBar = {
                Name = v4 .. " Bee", 
                Color = v5
            }
        };
    end);
    v9.AddRow(function() --[[ Line: 62 ]]
        -- upvalues: v7 (ref)
        return v7:Clone();
    end);
    v9.AddRow(function() --[[ Line: 66 ]]
        -- upvalues: v6 (ref), v4 (ref), v5 (ref)
        return v6.MakeAbilitiesBox(v4, v5);
    end);
    return v9;
end;
local v10 = {
    Speed = "Movespeed", 
    Attack = "AttackPower", 
    Energy = "MaxEnergy"
};
local v11 = {
    Speed = 21, 
    Attack = 8, 
    Energy = 80
};
local v12 = v1:Get("Basic");
local v13 = {
    Common = 0.5, 
    Rare = 0.35, 
    Epic = 0.2, 
    Legendary = 0.05, 
    Mythic = 0.05, 
    Event = 0.05
};
local function v20(v14, v15, v16) --[[ Line: 90 ]] --[[ Name: rangedGreen ]]
    local v17 = Color3.fromRGB(55, 243, 64);
    if v15 <= v16 then
        return v17, 1;
    else
        local v18 = v15 - v14;
        local v19 = math.sqrt((v16 - v14) / v18);
        return Color3.new(1, 1, 1):lerp(v17, v19), v19;
    end;
end;
v0.Update = function(v21) --[[ Line: 101 ]] --[[ Name: Update ]]
    -- upvalues: v4 (ref), v1 (copy), v7 (copy), l_TextColor3_0 (copy), l_v1_RarityColors_0 (copy), v13 (copy), v10 (copy), v12 (copy), v20 (copy), v11 (copy)
    v4 = v21;
    local v22 = v1:Get(v21);
    local l_Rarity_0 = v7:FindFirstChild("Rarity");
    l_Rarity_0.TextXAlignment = "Center";
    if v22.Rarity == "Common" then
        l_Rarity_0.TextStrokeTransparency = 1;
        l_Rarity_0.TextColor3 = l_TextColor3_0;
    else
        l_Rarity_0.TextStrokeTransparency = 0;
        l_Rarity_0.TextColor3 = l_v1_RarityColors_0[v22.Rarity];
        l_Rarity_0.TextStrokeColor3 = l_TextColor3_0;
    end;
    l_Rarity_0.Text = v22.Rarity;
    l_Rarity_0.BackgroundTransparency = v13[v22.Rarity];
    local l_Color_0 = v7:FindFirstChild("Color");
    l_Color_0.TextXAlignment = "Center";
    local v25 = 0;
    local v26 = nil;
    if v22.ColorType == "Red" then
        v26 = Color3.fromRGB(252, 72, 47);
    elseif v22.ColorType == "Blue" then
        v26 = Color3.fromRGB(86, 165, 255);
    else
        v26 = Color3.new(1, 1, 1);
        v25 = 0.5;
    end;
    l_Color_0.BackgroundColor3 = v26;
    if v22.ColorType == "None" then
        l_Color_0.Text = "Colorless";
        l_Color_0.TextTransparency = 0.5;
        l_Color_0.TextStrokeTransparency = 1;
        l_Color_0.TextColor3 = l_TextColor3_0;
    else
        l_Color_0.Text = v22.ColorType;
        l_Color_0.TextTransparency = 0;
        l_Color_0.TextStrokeTransparency = 0;
        l_Rarity_0.TextStrokeColor3 = l_TextColor3_0;
        l_Color_0.TextColor3 = Color3.new(1, 1, 1):lerp(v26, 0.25);
    end;
    l_Color_0.BackgroundTransparency = v25;
    v7:FindFirstChild("BeeImageBG"):FindFirstChild("BeeImage").Image = v22.Thumbnail;
    local v27 = Color3.fromRGB(234, 113, 93);
    for v28, v29 in pairs(v10) do
        local l_v7_FirstChild_0 = v7:FindFirstChild(v28);
        local v31 = v22[v29];
        if v28 == "Attack" then
            v31 = v31 * v22.AttackMultiplier;
        end;
        local v32 = 0.5;
        local v33 = nil;
        if v12[v29] < v31 then
            local _ = 1;
            local v35, v36 = v20(v12[v29], v11[v28], v31);
            v33 = v35;
            v32 = v32 - v36 * 0.5;
        elseif v31 < v12[v29] then
            v33 = v27;
            v32 = 0;
        else
            v33 = Color3.new(1, 1, 1);
        end;
        if v31 > 10000 then
            l_v7_FirstChild_0.Text = " " .. v28 .. ": \226\136\158";
        else
            l_v7_FirstChild_0.Text = " " .. v28 .. ": " .. require(game.ReplicatedStorage.Utils.FloatRound)(v31, 2);
        end;
        l_v7_FirstChild_0.TextScaled = string.len(l_v7_FirstChild_0.Text) > 11;
        l_v7_FirstChild_0.BackgroundColor3 = v33;
        l_v7_FirstChild_0.BackgroundTransparency = v32;
    end;
    local l_GatherAmount_0 = v22.GatherAmount;
    local l_GatherTime_0 = v22.GatherTime;
    local v39 = l_GatherAmount_0 / l_GatherTime_0;
    local v40 = v12.GatherAmount / v12.GatherTime;
    local l_Gathering_0 = v7:FindFirstChild("Gathering");
    l_Gathering_0.TextXAlignment = "Center";
    local v42 = nil;
    local v43 = nil;
    if v40 < v39 then
        local v44, v45 = v20(v40, 8, v39);
        v42 = v44;
        v43 = v45;
    elseif v39 < v40 then
        v42 = v27;
        v43 = 1;
    else
        v42 = Color3.new(1, 1, 1);
        v43 = 0;
    end;
    l_Gathering_0.BackgroundColor3 = v42;
    l_Gathering_0.BackgroundTransparency = 0.5 - 0.5 * v43;
    l_Gathering_0.Text = " Collects " .. l_GatherAmount_0 .. " Pollen in " .. l_GatherTime_0 .. " seconds";
    local l_HoneyProductionAmount_0 = v22.HoneyProductionAmount;
    local l_HoneyProductionTime_0 = v22.HoneyProductionTime;
    local v48 = l_HoneyProductionAmount_0 / l_HoneyProductionTime_0;
    local v49 = v12.HoneyProductionAmount / v12.HoneyProductionTime;
    local l_Honeymaking_0 = v7:FindFirstChild("Honeymaking");
    l_Honeymaking_0.TextXAlignment = "Center";
    local v51 = nil;
    local v52 = nil;
    if v49 < v48 then
        local v53, v54 = v20(v49, 100, v48);
        v51 = v53;
        v52 = v54;
    elseif v48 < v49 then
        v51 = v27;
        v52 = 1;
    else
        v51 = Color3.new(1, 1, 1);
        v52 = 0;
    end;
    l_Honeymaking_0.BackgroundColor3 = v51;
    l_Honeymaking_0.BackgroundTransparency = 0.5 - 0.5 * v52;
    l_Honeymaking_0.Text = " Makes " .. l_HoneyProductionAmount_0 .. " Honey in " .. l_HoneyProductionTime_0 .. " seconds";
    local l_GiftedHiveBonus_0 = v7:FindFirstChild("GiftedHiveBonus");
    l_GiftedHiveBonus_0.TextXAlignment = "Center";
    l_GiftedHiveBonus_0.Text = "\226\173\144 Gifted Hive Bonus: " .. v22.GiftedPerkDesc;
end;
return v0;
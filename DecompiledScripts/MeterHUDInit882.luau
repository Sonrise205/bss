local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_MeterHUD_0 = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui():WaitForChild("MeterHUD");
l_MeterHUD_0.Visible = true;
if require(game.ReplicatedStorage.Gui.GamepadUtil).IsXbox() then
    l_MeterHUD_0.Position = UDim2.new(0.5, 0, 0, 36);
end;
local v2 = {
    Stats = {}
};
v2.Update = function(v3, v4, v5) --[[ Line: 39 ]] --[[ Name: Update ]]
    -- upvalues: v2 (copy)
    local v6 = v2.Stats[v3];
    if not v6 then
        v6 = {
            LastTime = tick(), 
            LastUpTime = tick(), 
            Buffer = 0, 
            Value = v4, 
            TotalValue = v5
        };
        v2.Stats[v3] = v6;
        return;
    else
        local v7 = tick();
        local v8 = (v7 - v6.LastTime) * 1;
        if v6.TotalValue <= v5 then
            local v9 = math.max(v5 - v6.TotalValue, 0);
            v6.Buffer = (v6.Buffer * 9 + v9 * v8 * 1) / (9 + v8 * 1);
        end;
        if v6.TotalValue < v5 then
            v6.LastUpTime = v7;
        elseif v7 - v6.LastUpTime > 3 then
            v6.Buffer = 0;
        end;
        v6.LastTime = v7;
        v6.Value = v4;
        v6.TotalValue = v5;
        return;
    end;
end;
v2.Get = function(v10) --[[ Line: 87 ]] --[[ Name: Get ]]
    -- upvalues: v2 (copy)
    local v11 = v2.Stats[v10];
    if not v11 then
        return 0;
    elseif tick() - v11.LastUpTime > 4 then
        return 0;
    else
        return v11.Buffer * 2;
    end;
end;
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_MeterHUD_0);
local v12 = require(game.ReplicatedStorage.Gui.MouseoverBox);
local l_CoreStats_0 = l_LocalPlayer_0:WaitForChild("CoreStats");
local v14 = nil;
local v15 = nil;
local v16 = nil;
local v17 = nil;
local v18 = require(game.ReplicatedStorage.ClientStatCache);
v18.WaitUntilLoad();
local v19 = require(game.ReplicatedStorage.Translate);
local v20 = require(game.ReplicatedStorage.NumberCommas);
local l_HoneyMeter_0 = l_MeterHUD_0:WaitForChild("HoneyMeter");
l_HoneyMeter_0.TitleLabel.Text = v19("Honey");
v12.Register(l_HoneyMeter_0, "Honey (Used to purchase things)", workspace.TranslationContexts.SystemMenu);
local l_Honey_0 = l_CoreStats_0:WaitForChild("Honey");
v14 = l_Honey_0.Value;
local function v26(v23) --[[ Line: 141 ]] --[[ Name: setHoney ]]
    -- upvalues: v20 (copy), v14 (ref), v2 (copy), l_HoneyMeter_0 (copy)
    v23 = math.max(0, v23);
    local v24 = v20(v14);
    local v25 = math.floor(v2.Get("Honey") + 0.5);
    if v25 > 0 then
        l_HoneyMeter_0.Bar.PerSecLabel.Text = "(+" .. v20(v25) .. "/sec)";
    else
        l_HoneyMeter_0.Bar.PerSecLabel.Text = "";
    end;
    l_HoneyMeter_0.Bar.TextLabel.Text = v24;
end;
l_Honey_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 169 ]]
    -- upvalues: v14 (ref), l_Honey_0 (copy)
    v14 = l_Honey_0.Value;
end);
local v27 = require(game.ReplicatedStorage.NumberCommas);
local l_PollenMeter_0 = l_MeterHUD_0:WaitForChild("PollenMeter");
l_PollenMeter_0.TitleLabel.Text = v19("Pollen");
v12.Register(l_PollenMeter_0, "Pollen (Converted to Honey at the Hive)");
local l_Pollen_0 = l_CoreStats_0:WaitForChild("Pollen");
v15 = l_Pollen_0.Value;
local l_Capacity_0 = l_CoreStats_0:WaitForChild("Capacity");
local v31 = Color3.fromRGB(65, 255, 134);
local v32 = Color3.fromRGB(247, 0, 23);
local function v38(v33) --[[ Line: 195 ]] --[[ Name: setPollen ]]
    -- upvalues: l_Capacity_0 (copy), l_PollenMeter_0 (copy), v32 (copy), v31 (copy), v27 (copy), v2 (copy)
    v33 = math.max(0, v33);
    local l_Value_0 = l_Capacity_0.Value;
    local v35 = math.clamp(v33 / l_Value_0, 0, 1);
    if v35 >= 1 then
        l_PollenMeter_0.Bar.FillBar.BackgroundColor3 = v32;
    else
        l_PollenMeter_0.Bar.FillBar.BackgroundColor3 = v31:Lerp(v32, v35 * v35 * 0.9);
    end;
    local v36 = v27(v33) .. "/" .. v27(l_Value_0);
    local v37 = math.floor(v2.Get("Pollen") + 0.5);
    if v37 > 0 then
        l_PollenMeter_0.Bar.PerSecLabel.Text = "(+" .. v27(v37) .. "/sec)";
    else
        l_PollenMeter_0.Bar.PerSecLabel.Text = "";
    end;
    l_PollenMeter_0.Bar.TextLabel.Text = v36;
    l_PollenMeter_0.Bar.FillBar.Size = UDim2.new(v35, 0, 1, 0);
end;
l_Pollen_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 228 ]]
    -- upvalues: v15 (ref), l_Pollen_0 (copy)
    v15 = l_Pollen_0.Value;
end);
v38(l_Pollen_0.Value);
local v39 = 0;
while true do
    if v39 > 100 and v39 % 10 == 0 then
        v14 = l_Honey_0.Value;
        v15 = l_Pollen_0.Value;
        local v40 = v18:Get();
        if v40 then
            v16 = v40.Totals.Honey;
            v17 = v40.Totals.Pollen.All;
        end;
        v2.Update("Honey", v14, v16);
        v2.Update("Pollen", v15, v17);
    end;
    v39 = v39 + 1;
    if v14 then
        v26(v14);
        v14 = nil;
    end;
    if v15 then
        v38(v15);
        v15 = nil;
    end;
    wait(0.03333333333333333);
end;
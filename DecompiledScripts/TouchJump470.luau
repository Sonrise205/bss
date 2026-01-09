local l_Players_0 = game:GetService("Players");
local l_GuiService_0 = game:GetService("GuiService");
local v2 = {};
local v3 = require(script.Parent);
while not l_Players_0.LocalPlayer do
    wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_v3_Humanoid_0 = v3:GetHumanoid();
local v6 = nil;
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = false;
local v12 = 0;
local v13 = true;
local function _() --[[ Line: 37 ]] --[[ Name: disableButton ]]
    -- upvalues: v6 (ref), v7 (ref)
    v6.Visible = false;
    v7();
end;
local function _() --[[ Line: 42 ]] --[[ Name: enableButton ]]
    -- upvalues: l_v3_Humanoid_0 (ref), v11 (ref), v6 (ref)
    if l_v3_Humanoid_0 and v11 and v11 and l_v3_Humanoid_0.JumpPower > 0 then
        v6.Visible = true;
    end;
end;
local function _() --[[ Line: 52 ]] --[[ Name: updateEnabled ]]
    -- upvalues: v12 (ref), v13 (ref), l_v3_Humanoid_0 (ref), v11 (ref), v6 (ref), v7 (ref)
    if v12 > 0 and v13 then
        if l_v3_Humanoid_0 and v11 and v11 and l_v3_Humanoid_0.JumpPower > 0 then
            v6.Visible = true;
            return;
        end;
    else
        v6.Visible = false;
        v7();
    end;
end;
local function v18(v17) --[[ Line: 60 ]] --[[ Name: humanoidChanged ]]
    -- upvalues: v12 (ref), l_v3_Humanoid_0 (ref), v13 (ref), v11 (ref), v6 (ref), v7 (ref), v10 (ref)
    if v17 == "JumpPower" then
        v12 = l_v3_Humanoid_0.JumpPower;
        if v12 > 0 and v13 then
            if l_v3_Humanoid_0 and v11 and v11 and l_v3_Humanoid_0.JumpPower > 0 then
                v6.Visible = true;
                return;
            end;
        else
            v6.Visible = false;
            v7();
            return;
        end;
    elseif v17 == "Parent" and not l_v3_Humanoid_0.Parent then
        v10:disconnect();
    end;
end;
local function v21(v19, v20) --[[ Line: 71 ]] --[[ Name: humandoidStateEnabledChanged ]]
    -- upvalues: v13 (ref), v12 (ref), l_v3_Humanoid_0 (ref), v11 (ref), v6 (ref), v7 (ref)
    if v19 == Enum.HumanoidStateType.Jumping then
        v13 = v20;
        if v12 > 0 and v13 then
            if l_v3_Humanoid_0 and v11 and v11 and l_v3_Humanoid_0.JumpPower > 0 then
                v6.Visible = true;
                return;
            end;
        else
            v6.Visible = false;
            v7();
        end;
    end;
end;
local function v23(v22) --[[ Line: 78 ]] --[[ Name: characterAdded ]]
    -- upvalues: v10 (ref), l_v3_Humanoid_0 (ref), v3 (copy), v18 (copy), v9 (ref), v21 (copy), v12 (ref), v13 (ref), v11 (ref), v6 (ref), v7 (ref)
    if v10 then
        v10:disconnect();
    end;
    l_v3_Humanoid_0 = nil;
    repeat
        l_v3_Humanoid_0 = v3:GetHumanoid();
        wait();
    until l_v3_Humanoid_0 and l_v3_Humanoid_0.Parent == v22;
    v10 = l_v3_Humanoid_0.Changed:connect(v18);
    v9 = l_v3_Humanoid_0.StateEnabledChanged:connect(v21);
    v12 = l_v3_Humanoid_0.JumpPower;
    v13 = l_v3_Humanoid_0:GetStateEnabled(Enum.HumanoidStateType.Jumping);
    if v12 > 0 and v13 then
        if l_v3_Humanoid_0 and v11 and v11 and l_v3_Humanoid_0.JumpPower > 0 then
            v6.Visible = true;
            return;
        end;
    else
        v6.Visible = false;
        v7();
    end;
end;
local function _() --[[ Line: 95 ]] --[[ Name: setupCharacterAddedFunction ]]
    -- upvalues: v8 (ref), l_LocalPlayer_0 (copy), v23 (copy)
    v8 = l_LocalPlayer_0.CharacterAdded:connect(v23);
    if l_LocalPlayer_0.Character then
        v23(l_LocalPlayer_0.Character);
    end;
end;
v2.Enable = function(_) --[[ Line: 103 ]] --[[ Name: Enable ]]
    -- upvalues: v11 (ref), l_v3_Humanoid_0 (ref), v6 (ref)
    v11 = true;
    if l_v3_Humanoid_0 and v11 and v11 and l_v3_Humanoid_0.JumpPower > 0 then
        v6.Visible = true;
    end;
end;
v2.Disable = function(_) --[[ Line: 108 ]] --[[ Name: Disable ]]
    -- upvalues: v11 (ref), v6 (ref), v7 (ref)
    v11 = false;
    v6.Visible = false;
    v7();
end;
v2.Create = function(_, v28) --[[ Line: 113 ]] --[[ Name: Create ]]
    -- upvalues: v6 (ref), v3 (copy), v7 (ref), l_GuiService_0 (copy), v8 (ref), l_LocalPlayer_0 (copy), v23 (copy)
    if v6 then
        v6:Destroy();
        v6 = nil;
    end;
    local v29 = math.min(v28.AbsoluteSize.x, v28.AbsoluteSize.y) <= 500;
    local v30 = v29 and 70 or 120;
    v6 = Instance.new("ImageButton");
    v6.Name = "JumpButton";
    v6.Visible = false;
    v6.BackgroundTransparency = 1;
    v6.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    v6.ImageRectOffset = Vector2.new(1, 146);
    v6.ImageRectSize = Vector2.new(144, 144);
    v6.Size = UDim2.new(0, v30, 0, v30);
    v6.Position = v29 and UDim2.new(1, -(v30 * 1.5 - 10), 1, -v30 - 20) or UDim2.new(1, -(v30 * 1.5 - 10), 1, -v30 * 1.75);
    local v31 = nil;
    v6.InputBegan:connect(function(v32) --[[ Line: 136 ]]
        -- upvalues: v31 (ref), v6 (ref), v3 (ref)
        if v31 or v32.UserInputType ~= Enum.UserInputType.Touch or v32.UserInputState ~= Enum.UserInputState.Begin then
            return;
        else
            v31 = v32;
            v6.ImageRectOffset = Vector2.new(146, 146);
            v3:SetIsJumping(true);
            return;
        end;
    end);
    v7 = function() --[[ Line: 149 ]]
        -- upvalues: v31 (ref), v3 (ref), v6 (ref)
        v31 = nil;
        v3:SetIsJumping(false);
        v6.ImageRectOffset = Vector2.new(1, 146);
    end;
    v6.InputEnded:connect(function(v33) --[[ Line: 155 ]]
        -- upvalues: v31 (ref), v7 (ref)
        if v33 == v31 then
            v7();
        end;
    end);
    l_GuiService_0.MenuOpened:connect(function() --[[ Line: 161 ]]
        -- upvalues: v31 (ref), v7 (ref)
        if v31 then
            v7();
        end;
    end);
    if not v8 then
        v8 = l_LocalPlayer_0.CharacterAdded:connect(v23);
        if l_LocalPlayer_0.Character then
            v23(l_LocalPlayer_0.Character);
        end;
    end;
    v6.Parent = v28;
end;
return v2;
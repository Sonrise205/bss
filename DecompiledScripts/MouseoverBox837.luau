local v0 = {};
local v1 = require(game.ReplicatedStorage.ScreenInfo);
local v2 = v1.CheckIfMobile();
local v3 = v1.GetTileScale();
local v4 = require(game.ReplicatedStorage.Translate);
local l_TextLabel_0 = Instance.new("TextLabel");
l_TextLabel_0.Name = "MouseoverBox";
l_TextLabel_0.BackgroundColor3 = Color3.new(0, 0, 0);
l_TextLabel_0.BackgroundTransparency = 0.2;
l_TextLabel_0.Size = UDim2.new(0, 256 * v3, 0, 256 * v3);
l_TextLabel_0.Font = script.Parent:WaitForChild("DefaultFont").Value;
l_TextLabel_0.TextSize = 16 * v3;
l_TextLabel_0.TextWrapped = false;
l_TextLabel_0.AnchorPoint = Vector2.new(0, 0);
l_TextLabel_0.TextColor3 = Color3.new(1, 1, 1);
l_TextLabel_0.Visible = false;
l_TextLabel_0.AutoLocalize = false;
local v6 = nil;
local function _() --[[ Line: 30 ]] --[[ Name: getMouse ]]
    return game:GetService("Players").LocalPlayer:GetMouse();
end;
local function _() --[[ Line: 35 ]] --[[ Name: setAnchorPoint ]]
    -- upvalues: v6 (ref), l_TextLabel_0 (copy)
    local l_Mouse_0 = game:GetService("Players").LocalPlayer:GetMouse();
    local l_X_0 = l_Mouse_0.X;
    local l_Y_0 = l_Mouse_0.Y;
    local l_AbsoluteSize_0 = v6.AbsoluteSize;
    local v12 = l_X_0 / l_AbsoluteSize_0.X;
    local v13 = l_Y_0 / l_AbsoluteSize_0.Y;
    local v14 = 0;
    local v15 = 0;
    if v12 > 0.5 then
        v14 = 1;
    end;
    if v13 > 0.5 then
        v15 = 1;
    end;
    l_TextLabel_0.AnchorPoint = Vector2.new(v14, v15);
    return l_X_0, l_Y_0;
end;
local v17 = nil;
local v18 = nil;
local v19 = nil;
local function v23() --[[ Line: 57 ]] --[[ Name: updateText ]]
    -- upvalues: v18 (ref), v0 (copy), l_TextLabel_0 (copy), v4 (copy), v19 (ref)
    local v20 = type(v18);
    local v21 = nil;
    if v20 == "string" then
        v21 = v18;
    elseif v20 == "function" then
        v21 = v18();
    end;
    if v21 == nil then
        v0.Hide();
        return;
    else
        l_TextLabel_0.Text = v4(v21, v19);
        local l_TextBounds_0 = l_TextLabel_0.TextBounds;
        l_TextLabel_0.Size = UDim2.new(0, l_TextBounds_0.X + 32, 0, l_TextBounds_0.Y);
        return;
    end;
end;
v0.Show = function(v24, v25, v26, v27, v28) --[[ Line: 89 ]] --[[ Name: Show ]]
    -- upvalues: v6 (ref), v17 (ref), v18 (ref), v19 (ref), l_TextLabel_0 (copy), v0 (copy), v23 (copy)
    if v6 == nil then
        return;
    else
        v17 = v26;
        v18 = v27;
        v19 = v28;
        l_TextLabel_0.Visible = true;
        v0.Move(v24, v25, v26, v27, v28);
        v23();
        return;
    end;
end;
v0.Move = function(v29, v30, v31, v32, v33) --[[ Line: 99 ]] --[[ Name: Move ]]
    -- upvalues: v6 (ref), v17 (ref), v0 (copy), l_TextLabel_0 (copy)
    if v6 == nil then
        return;
    elseif v17 ~= v31 then
        v0.Show(v29, v30, v31, v32, v33);
        return;
    else
        local l_Mouse_1 = game:GetService("Players").LocalPlayer:GetMouse();
        local l_X_1 = l_Mouse_1.X;
        local l_Y_1 = l_Mouse_1.Y;
        local l_AbsoluteSize_1 = v6.AbsoluteSize;
        local v38 = l_X_1 / l_AbsoluteSize_1.X;
        local v39 = l_Y_1 / l_AbsoluteSize_1.Y;
        local v40 = 0;
        local v41 = 0;
        if v38 > 0.5 then
            v40 = 1;
        end;
        if v39 > 0.5 then
            v41 = 1;
        end;
        l_TextLabel_0.AnchorPoint = Vector2.new(v40, v41);
        l_TextLabel_0.Position = UDim2.new(0, l_X_1, 0, l_Y_1);
        return;
    end;
end;
v0.Hide = function(_) --[[ Line: 109 ]] --[[ Name: Hide ]]
    -- upvalues: v6 (ref), v17 (ref), v18 (ref), v19 (ref), l_TextLabel_0 (copy)
    if v6 == nil then
        return;
    else
        v17 = nil;
        v18 = nil;
        v19 = nil;
        l_TextLabel_0.Visible = false;
        return;
    end;
end;
v0.Register = function(v43, v44, v45) --[[ Line: 124 ]] --[[ Name: Register ]]
    -- upvalues: v0 (copy), v2 (copy), v17 (ref)
    local v46 = false;
    local v47 = {};
    local v50 = v43.MouseEnter:connect(function(v48, v49) --[[ Line: 131 ]]
        -- upvalues: v46 (ref), v0 (ref), v43 (copy), v44 (copy), v45 (copy)
        if v46 then
            return;
        else
            v0.Show(v48, v49, v43, v44, v45);
            return;
        end;
    end);
    local v53 = v43.MouseMoved:connect(function(v51, v52) --[[ Line: 137 ]]
        -- upvalues: v46 (ref), v0 (ref), v43 (copy), v44 (copy), v45 (copy)
        if v46 then
            return;
        else
            v0.Move(v51, v52, v43, v44, v45);
            return;
        end;
    end);
    local v56 = v43.MouseLeave:connect(function(_, _) --[[ Line: 142 ]]
        -- upvalues: v0 (ref), v43 (copy)
        v0.Hide(v43);
    end);
    v47 = if not not v43:IsA("ImageButton") or v43:IsA("TextButton") then {
        v50, 
        v53, 
        v56, 
        (v43.MouseButton1Up:connect(function() --[[ Line: 148 ]]
            -- upvalues: v46 (ref), v2 (ref), v0 (ref), v43 (copy)
            if v46 then
                return;
            else
                v46 = true;
                if v2 then
                    wait(0.75);
                end;
                v0.Hide(v43);
                if not v2 then
                    wait(0.5);
                end;
                v46 = false;
                return;
            end;
        end))
    } else {
        v50, 
        v53, 
        v56
    };
    v43.Destroying:Connect(function() --[[ Line: 161 ]]
        -- upvalues: v47 (ref), v43 (copy), v17 (ref), v0 (ref)
        for _, v58 in ipairs(v47) do
            v58:Disconnect();
        end;
        if v43 == v17 then
            v0.Hide();
        end;
    end);
    return v47;
end;
v0.Init = function() --[[ Line: 174 ]] --[[ Name: Init ]]
    -- upvalues: v6 (ref), l_TextLabel_0 (copy), v17 (ref), v23 (copy)
    v6 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
    l_TextLabel_0.Parent = v6;
    spawn(function() --[[ Line: 184 ]]
        -- upvalues: v17 (ref), v23 (ref)
        while wait() do
            if v17 ~= nil then
                v23();
            end;
        end;
    end);
end;
return v0;
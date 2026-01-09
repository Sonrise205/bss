local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GameSettings_0 = UserSettings().GameSettings;
local v3 = {};
while not l_Players_0.LocalPlayer do
    l_Players_0.PlayerAdded:wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = false;
local v11 = false;
local v12 = false;
local v13 = false;
v3.OnShiftLockToggled = Instance.new("BindableEvent");
local function _() --[[ Line: 42 ]] --[[ Name: isShiftLockMode ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_GameSettings_0 (copy)
    return l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
end;
v10 = l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
local function v15() --[[ Line: 72 ]] --[[ Name: onShiftLockToggled ]]
    -- upvalues: v11 (ref), v8 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v3 (copy)
    v11 = not v11;
    if v11 then
        v8.Image = "rbxasset://textures/ui/mouseLock_on.png";
        if l_l_LocalPlayer_0_Mouse_0 then
            l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
        end;
    else
        v8.Image = "rbxasset://textures/ui/mouseLock_off.png";
        if l_l_LocalPlayer_0_Mouse_0 then
            l_l_LocalPlayer_0_Mouse_0.Icon = "";
        end;
    end;
    v3.OnShiftLockToggled:Fire();
end;
local v16 = false;
local function v22(v17) --[[ Line: 95 ]] --[[ Name: initialize ]]
    -- upvalues: v16 (ref), v7 (ref), l_PlayerGui_0 (copy), v8 (ref), v15 (copy), v11 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v3 (copy), v10 (ref)
    if v17 then
        if v16 then
            return;
        elseif v7 then
            return;
        else
            v16 = true;
            v7 = l_PlayerGui_0:WaitForChild("ShiftLockButton");
            v8 = v7.MouseLockLabel;
            v8.MouseButton1Click:connect(v15);
            v8.Image = v11 and "rbxasset://textures/ui/mouseLock_on.png" or "rbxasset://textures/ui/mouseLock_off.png";
            v8.Visible = true;
            return;
        end;
    else
        if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
            game:GetService("ContextActionService"):BindAction("LTriggerShiftLock", function(_, v19, _) --[[ Line: 119 ]]
                -- upvalues: v11 (ref), v8 (ref), l_l_LocalPlayer_0_Mouse_0 (ref), v3 (ref)
                if v19 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                else
                    v11 = not v11;
                    if v11 then
                        v8.Image = "rbxasset://textures/ui/mouseLock_on.png";
                        if l_l_LocalPlayer_0_Mouse_0 then
                            l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
                        end;
                    else
                        v8.Image = "rbxasset://textures/ui/mouseLock_off.png";
                        if l_l_LocalPlayer_0_Mouse_0 then
                            l_l_LocalPlayer_0_Mouse_0.Icon = "";
                        end;
                    end;
                    v3.OnShiftLockToggled:Fire();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonL2);
        end;
        if v7 then
            v7:Destroy();
            v7 = nil;
        end;
        v7 = Instance.new("ScreenGui");
        v7.Name = "ControlGui";
        local l_Frame_0 = Instance.new("Frame");
        l_Frame_0.Name = "BottomLeftControl";
        l_Frame_0.Size = UDim2.new(0, 130, 0, 46);
        l_Frame_0.Position = UDim2.new(0, 0, 1, -46);
        l_Frame_0.BackgroundTransparency = 1;
        l_Frame_0.Parent = v7;
        v8 = Instance.new("ImageButton");
        v8.Name = "MouseLockLabel";
        v8.Size = UDim2.new(0, 31, 0, 31);
        v8.Position = UDim2.new(0, 12, 0, 2);
        v8.BackgroundTransparency = 1;
        v8.Image = v11 and "rbxasset://textures/ui/mouseLock_on.png" or "rbxasset://textures/ui/mouseLock_off.png";
        v8.Visible = true;
        v8.Parent = l_Frame_0;
        v8.MouseButton1Click:connect(v15);
        v7.Parent = v10 and l_PlayerGui_0 or nil;
        return;
    end;
end;
v3.IsShiftLocked = function(_) --[[ Line: 164 ]] --[[ Name: IsShiftLocked ]]
    -- upvalues: v10 (ref), v11 (ref)
    return v10 and v11;
end;
v3.SetIsInFirstPerson = function(_, v25) --[[ Line: 168 ]] --[[ Name: SetIsInFirstPerson ]]
    -- upvalues: v13 (ref)
    v13 = v25;
end;
local _ = function(_, _, _) --[[ Line: 173 ]]
    -- upvalues: v10 (ref), v11 (ref), v8 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v3 (copy)
    if v10 then
        v11 = not v11;
        if v11 then
            v8.Image = "rbxasset://textures/ui/mouseLock_on.png";
            if l_l_LocalPlayer_0_Mouse_0 then
                l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
            end;
        else
            v8.Image = "rbxasset://textures/ui/mouseLock_off.png";
            if l_l_LocalPlayer_0_Mouse_0 then
                l_l_LocalPlayer_0_Mouse_0.Icon = "";
            end;
        end;
        v3.OnShiftLockToggled:Fire();
    end;
end;
local function _() --[[ Line: 179 ]] --[[ Name: disableShiftLock ]]
    -- upvalues: v7 (ref), v10 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v9 (ref), v12 (ref), v3 (copy)
    if v7 then
        v7.Parent = nil;
    end;
    v10 = false;
    if l_l_LocalPlayer_0_Mouse_0 then
        l_l_LocalPlayer_0_Mouse_0.Icon = "";
    end;
    if v9 then
        v9:disconnect();
        v9 = nil;
    end;
    v12 = false;
    v3.OnShiftLockToggled:Fire();
end;
local function v33(v31, v32) --[[ Line: 192 ]] --[[ Name: onShiftInputBegan ]]
    -- upvalues: v10 (ref), v11 (ref), v8 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v3 (copy)
    if v32 then
        return;
    else
        if v31.UserInputType == Enum.UserInputType.Keyboard and (v31.KeyCode == Enum.KeyCode.LeftShift or v31.KeyCode == Enum.KeyCode.RightShift) and v10 then
            v11 = not v11;
            if v11 then
                v8.Image = "rbxasset://textures/ui/mouseLock_on.png";
                if l_l_LocalPlayer_0_Mouse_0 then
                    l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
                end;
            else
                v8.Image = "rbxasset://textures/ui/mouseLock_off.png";
                if l_l_LocalPlayer_0_Mouse_0 then
                    l_l_LocalPlayer_0_Mouse_0.Icon = "";
                end;
            end;
            v3.OnShiftLockToggled:Fire();
        end;
        return;
    end;
end;
local function _() --[[ Line: 201 ]] --[[ Name: enableShiftLock ]]
    -- upvalues: v10 (ref), l_LocalPlayer_0 (copy), l_GameSettings_0 (copy), v7 (ref), l_PlayerGui_0 (copy), v11 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v3 (copy), v12 (ref), v9 (ref), l_UserInputService_0 (copy), v33 (copy)
    v10 = l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
    if v10 then
        if v7 then
            v7.Parent = l_PlayerGui_0;
        end;
        if v11 then
            if l_l_LocalPlayer_0_Mouse_0 then
                l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
            end;
            v3.OnShiftLockToggled:Fire();
        end;
        if not v12 then
            v9 = l_UserInputService_0.InputBegan:connect(v33);
            v12 = true;
        end;
    end;
end;
l_GameSettings_0.Changed:connect(function(v35) --[[ Line: 218 ]]
    -- upvalues: l_GameSettings_0 (copy), v10 (ref), l_LocalPlayer_0 (copy), v7 (ref), l_PlayerGui_0 (copy), v11 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v3 (copy), v12 (ref), v9 (ref), l_UserInputService_0 (copy), v33 (copy)
    if v35 == "ControlMode" then
        if l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch then
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v7 then
                    v7.Parent = l_PlayerGui_0;
                end;
                if v11 then
                    if l_l_LocalPlayer_0_Mouse_0 then
                        l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
                    end;
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:connect(v33);
                    v12 = true;
                    return;
                end;
            end;
        else
            if v7 then
                v7.Parent = nil;
            end;
            v10 = false;
            if l_l_LocalPlayer_0_Mouse_0 then
                l_l_LocalPlayer_0_Mouse_0.Icon = "";
            end;
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        end;
    elseif v35 == "ComputerMovementMode" then
        if l_GameSettings_0.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            if v7 then
                v7.Parent = nil;
            end;
            v10 = false;
            if l_l_LocalPlayer_0_Mouse_0 then
                l_l_LocalPlayer_0_Mouse_0.Icon = "";
            end;
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        else
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v7 then
                    v7.Parent = l_PlayerGui_0;
                end;
                if v11 then
                    if l_l_LocalPlayer_0_Mouse_0 then
                        l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
                    end;
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:connect(v33);
                    v12 = true;
                end;
            end;
        end;
    end;
end);
l_LocalPlayer_0.Changed:connect(function(v36) --[[ Line: 234 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v10 (ref), l_GameSettings_0 (copy), v7 (ref), l_PlayerGui_0 (copy), v11 (ref), l_l_LocalPlayer_0_Mouse_0 (copy), v3 (copy), v12 (ref), v9 (ref), l_UserInputService_0 (copy), v33 (copy)
    if v36 == "DevEnableMouseLock" then
        if l_LocalPlayer_0.DevEnableMouseLock then
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v7 then
                    v7.Parent = l_PlayerGui_0;
                end;
                if v11 then
                    if l_l_LocalPlayer_0_Mouse_0 then
                        l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
                    end;
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:connect(v33);
                    v12 = true;
                    return;
                end;
            end;
        else
            if v7 then
                v7.Parent = nil;
            end;
            v10 = false;
            if l_l_LocalPlayer_0_Mouse_0 then
                l_l_LocalPlayer_0_Mouse_0.Icon = "";
            end;
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        end;
    elseif v36 == "DevComputerMovementMode" then
        if l_LocalPlayer_0.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or l_LocalPlayer_0.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
            if v7 then
                v7.Parent = nil;
            end;
            v10 = false;
            if l_l_LocalPlayer_0_Mouse_0 then
                l_l_LocalPlayer_0_Mouse_0.Icon = "";
            end;
            if v9 then
                v9:disconnect();
                v9 = nil;
            end;
            v12 = false;
            v3.OnShiftLockToggled:Fire();
            return;
        else
            v10 = l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            if v10 then
                if v7 then
                    v7.Parent = l_PlayerGui_0;
                end;
                if v11 then
                    if l_l_LocalPlayer_0_Mouse_0 then
                        l_l_LocalPlayer_0_Mouse_0.Icon = "rbxasset://textures/MouseLockedCursor.png";
                    end;
                    v3.OnShiftLockToggled:Fire();
                end;
                if not v12 then
                    v9 = l_UserInputService_0.InputBegan:connect(v33);
                    v12 = true;
                end;
            end;
        end;
    end;
end);
l_LocalPlayer_0.CharacterAdded:connect(function(_) --[[ Line: 252 ]]
    -- upvalues: v22 (copy), l_UserInputService_0 (copy)
    v22(l_UserInputService_0.TouchEnabled);
end);
v22(l_UserInputService_0.TouchEnabled);
if l_LocalPlayer_0.DevEnableMouseLock and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and l_GameSettings_0.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove and l_LocalPlayer_0.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
    v9 = l_UserInputService_0.InputBegan:connect(v33);
    v12 = true;
end;
return v3;
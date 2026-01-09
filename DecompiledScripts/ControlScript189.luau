local _ = game:GetService("ContextActionService");
local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_VRService_0 = game:GetService("VRService");
local l_GameSettings_0 = UserSettings().GameSettings;
while not l_UserInputService_0.KeyboardEnabled and not l_UserInputService_0.TouchEnabled and not l_UserInputService_0.GamepadEnabled do
    wait();
end;
while not l_Players_0.LocalPlayer do
    wait();
end;
local v5 = nil;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_TouchEnabled_0 = l_UserInputService_0.TouchEnabled;
local v9 = l_TouchEnabled_0 and l_GameSettings_0.TouchMovementMode or l_GameSettings_0.ComputerMovementMode;
local v10 = l_TouchEnabled_0 and l_LocalPlayer_0.DevTouchMovementMode or l_LocalPlayer_0.DevComputerMovementMode;
local v11 = l_TouchEnabled_0 and v10 == Enum.DevTouchMovementMode.UserChoice or v10 == Enum.DevComputerMovementMode.UserChoice;
local v12 = nil;
local v13 = nil;
local l_ModalEnabled_0 = l_UserInputService_0.ModalEnabled;
local v15 = nil;
local v16 = false;
local l_PlayerScripts_0 = l_LocalPlayer_0:WaitForChild("PlayerScripts");
local l_l_PlayerScripts_0_0 = l_PlayerScripts_0 --[[ copy: 18 -> 36 ]];
if pcall(function() --[[ Line: 58 ]]
    -- upvalues: l_l_PlayerScripts_0_0 (copy)
    l_l_PlayerScripts_0_0:RegisterTouchMovementMode(Enum.TouchMovementMode.Default);
end) then
    l_PlayerScripts_0:RegisterTouchMovementMode(Enum.TouchMovementMode.Thumbstick);
    l_PlayerScripts_0:RegisterTouchMovementMode(Enum.TouchMovementMode.DPad);
    l_PlayerScripts_0:RegisterTouchMovementMode(Enum.TouchMovementMode.Thumbpad);
    l_PlayerScripts_0:RegisterTouchMovementMode(Enum.TouchMovementMode.ClickToMove);
    l_PlayerScripts_0:RegisterTouchMovementMode(Enum.TouchMovementMode.DynamicThumbstick);
    l_PlayerScripts_0:RegisterComputerMovementMode(Enum.ComputerMovementMode.Default);
    l_PlayerScripts_0:RegisterComputerMovementMode(Enum.ComputerMovementMode.KeyboardMouse);
    l_PlayerScripts_0:RegisterComputerMovementMode(Enum.ComputerMovementMode.ClickToMove);
end;
l_PlayerScripts_0 = pcall(function() --[[ Line: 73 ]]
    return Enum.DevTouchMovementMode.DynamicThumbstick and Enum.TouchMovementMode.DynamicThumbstick;
end);
local v19 = nil;
local v20 = {};
local v21 = {
    Current = nil
};
v21.SwitchTo = function(_, v23) --[[ Line: 83 ]] --[[ Name: SwitchTo ]]
    -- upvalues: v21 (copy)
    if v21.Current == v23 then
        return;
    else
        if v21.Current then
            v21.Current:Disable();
        end;
        v21.Current = v23;
        if v21.Current then
            v21.Current:Enable();
        end;
        return;
    end;
end;
v21.IsTouchJumpModuleUsed = function(_) --[[ Line: 97 ]] --[[ Name: IsTouchJumpModuleUsed ]]
    -- upvalues: v16 (ref)
    return v16;
end;
local l_MasterControl_0 = require(script:WaitForChild("MasterControl"));
l_MasterControl_0.ControlState = v21;
local l_MasterControl_1 = script.MasterControl;
local l_DynamicThumbstick_0 = require(l_MasterControl_1:WaitForChild("DynamicThumbstick"));
local l_Thumbstick_0 = require(l_MasterControl_1:WaitForChild("Thumbstick"));
local l_Thumbpad_0 = require(l_MasterControl_1:WaitForChild("Thumbpad"));
local l_DPad_0 = require(l_MasterControl_1:WaitForChild("DPad"));
local l_TouchJump_0 = require(l_MasterControl_1:WaitForChild("TouchJump"));
local l_ClickToMoveController_0 = require(l_MasterControl_1:WaitForChild("ClickToMoveController"));
l_MasterControl_0.TouchJumpModule = l_TouchJump_0;
local l_VRNavigation_0 = require(l_MasterControl_1:WaitForChild("VRNavigation"));
local l_KeyboardMovement_0 = require(l_MasterControl_1:WaitForChild("KeyboardMovement"));
v20.Gamepad = require(l_MasterControl_1:WaitForChild("Gamepad"));
getTouchModule = function() --[[ Line: 118 ]] --[[ Name: getTouchModule ]]
    -- upvalues: v11 (ref), l_PlayerScripts_0 (copy), v10 (ref), l_DynamicThumbstick_0 (copy), v16 (ref), l_Thumbstick_0 (copy), l_Thumbpad_0 (copy), l_DPad_0 (copy), l_ClickToMoveController_0 (copy), v9 (ref)
    local v35 = nil;
    if not v11 then
        if l_PlayerScripts_0 and v10 == Enum.DevTouchMovementMode.DynamicThumbstick then
            v35 = l_DynamicThumbstick_0;
            v16 = true;
            return v35;
        elseif v10 == Enum.DevTouchMovementMode.Thumbstick then
            v35 = l_Thumbstick_0;
            v16 = true;
            return v35;
        elseif v10 == Enum.DevTouchMovementMode.Thumbpad then
            v35 = l_Thumbpad_0;
            v16 = true;
            return v35;
        elseif v10 == Enum.DevTouchMovementMode.DPad then
            v35 = l_DPad_0;
            v16 = false;
            return v35;
        elseif v10 == Enum.DevTouchMovementMode.ClickToMove then
            v35 = l_ClickToMoveController_0;
            v16 = false;
            return v35;
        elseif v10 == Enum.DevTouchMovementMode.Scriptable then
            return nil;
        end;
    elseif l_PlayerScripts_0 and v9 == Enum.TouchMovementMode.DynamicThumbstick then
        v35 = l_DynamicThumbstick_0;
        v16 = true;
        return v35;
    elseif v9 == Enum.TouchMovementMode.Default or v9 == Enum.TouchMovementMode.Thumbstick then
        v35 = l_Thumbstick_0;
        v16 = true;
        return v35;
    elseif v9 == Enum.TouchMovementMode.Thumbpad then
        v35 = l_Thumbpad_0;
        v16 = true;
        return v35;
    elseif v9 == Enum.TouchMovementMode.DPad then
        v35 = l_DPad_0;
        v16 = false;
        return v35;
    elseif v9 == Enum.TouchMovementMode.ClickToMove then
        v35 = l_ClickToMoveController_0;
        v16 = false;
    end;
    return v35;
end;
setJumpModule = function(v36) --[[ Line: 161 ]] --[[ Name: setJumpModule ]]
    -- upvalues: l_TouchJump_0 (copy), v21 (copy), v20 (copy)
    if not v36 then
        l_TouchJump_0:Disable();
        return;
    else
        if v21.Current == v20.Touch then
            l_TouchJump_0:Enable();
        end;
        return;
    end;
end;
setClickToMove = function() --[[ Line: 169 ]] --[[ Name: setClickToMove ]]
    -- upvalues: v10 (ref), v9 (ref), v5 (ref), v19 (ref), v21 (copy)
    if v10 == Enum.DevTouchMovementMode.ClickToMove or v10 == Enum.DevComputerMovementMode.ClickToMove or v9 == Enum.ComputerMovementMode.ClickToMove or v9 == Enum.TouchMovementMode.ClickToMove then
        if v5 == Enum.UserInputType.Touch then
            v19 = v21.Current;
            return;
        end;
    elseif v19 then
        v19:Disable();
        v19 = nil;
    end;
end;
v20.Touch = {};
v20.Touch.Current = nil;
v20.Touch.LocalPlayerChangedCon = nil;
v20.Touch.GameSettingsChangedCon = nil;
v20.Touch.RefreshControlStyle = function(_) --[[ Line: 186 ]] --[[ Name: RefreshControlStyle ]]
    -- upvalues: v20 (copy), l_TouchJump_0 (copy)
    if v20.Touch.Current then
        v20.Touch.Current:Disable();
    end;
    setJumpModule(false);
    l_TouchJump_0:Disable();
    v20.Touch:Enable();
end;
v20.Touch.DisconnectEvents = function(_) --[[ Line: 194 ]] --[[ Name: DisconnectEvents ]]
    -- upvalues: v20 (copy)
    if v20.Touch.LocalPlayerChangedCon then
        v20.Touch.LocalPlayerChangedCon:disconnect();
        v20.Touch.LocalPlayerChangedCon = nil;
    end;
    if v20.Touch.GameSettingsChangedCon then
        v20.Touch.GameSettingsChangedCon:disconnect();
        v20.Touch.GameSettingsChangedCon = nil;
    end;
end;
local function v41(_) --[[ Line: 204 ]] --[[ Name: Enable ]]
    -- upvalues: v10 (ref), l_LocalPlayer_0 (copy), v11 (ref), v9 (ref), l_GameSettings_0 (copy), v16 (ref), v20 (copy), l_TouchJump_0 (copy)
    v10 = l_LocalPlayer_0.DevTouchMovementMode;
    v11 = v10 == Enum.DevTouchMovementMode.UserChoice;
    if v11 then
        v9 = l_GameSettings_0.TouchMovementMode;
    end;
    local v40 = getTouchModule();
    if v40 then
        setClickToMove();
        setJumpModule(v16);
        v40:Enable();
        v20.Touch.Current = v40;
        if v16 then
            l_TouchJump_0:Enable();
        end;
    end;
    v20.Touch:DisconnectEvents();
    v20.Touch.LocalPlayerChangedCon = l_LocalPlayer_0:GetPropertyChangedSignal("DevTouchMovementMode"):connect(function() --[[ Line: 224 ]]
        -- upvalues: v20 (ref)
        v20.Touch:RefreshControlStyle();
    end);
    v20.Touch.GameSettingsChangedCon = l_GameSettings_0:GetPropertyChangedSignal("TouchMovementMode"):connect(function() --[[ Line: 227 ]]
        -- upvalues: v20 (ref)
        v20.Touch:RefreshControlStyle();
    end);
end;
v20.Touch.Enable = v41;
v41 = function(_) --[[ Line: 231 ]] --[[ Name: Disable ]]
    -- upvalues: v20 (copy), l_Thumbstick_0 (copy), l_DPad_0 (copy), l_Thumbpad_0 (copy), l_DynamicThumbstick_0 (copy), l_TouchJump_0 (copy), v9 (ref), l_ClickToMoveController_0 (copy)
    v20.Touch:DisconnectEvents();
    local v43 = getTouchModule();
    if v43 == l_Thumbstick_0 or v43 == l_DPad_0 or v43 == l_Thumbpad_0 or v43 == l_DynamicThumbstick_0 then
        v43:Disable();
        setJumpModule(false);
        l_TouchJump_0:Disable();
    end;
    if v9 == Enum.ComputerMovementMode.ClickToMove then
        l_ClickToMoveController_0:Disable();
    end;
end;
v20.Touch.Disable = v41;
v41 = function() --[[ Line: 251 ]] --[[ Name: getKeyboardModule ]]
    -- upvalues: v11 (ref), v10 (ref), l_KeyboardMovement_0 (copy), v9 (ref)
    local v44 = nil;
    if not v11 then
        if v10 == Enum.DevComputerMovementMode.KeyboardMouse then
            return l_KeyboardMovement_0;
        elseif v10 == Enum.DevComputerMovementMode.ClickToMove then
            return l_KeyboardMovement_0;
        end;
    elseif v9 == Enum.ComputerMovementMode.KeyboardMouse or v9 == Enum.ComputerMovementMode.Default then
        return l_KeyboardMovement_0;
    elseif v9 == Enum.ComputerMovementMode.ClickToMove then
        v44 = l_KeyboardMovement_0;
    end;
    return v44;
end;
v20.Keyboard = {};
v20.Keyboard.RefreshControlStyle = function(_) --[[ Line: 272 ]] --[[ Name: RefreshControlStyle ]]
    -- upvalues: v20 (copy)
    v20.Keyboard:Disable();
    v20.Keyboard:Enable();
end;
local function v50(_) --[[ Line: 276 ]] --[[ Name: Enable ]]
    -- upvalues: v10 (ref), l_LocalPlayer_0 (copy), v11 (ref), v9 (ref), l_GameSettings_0 (copy), v41 (copy), l_ClickToMoveController_0 (copy), v20 (copy)
    v10 = l_LocalPlayer_0.DevComputerMovementMode;
    v11 = v10 == Enum.DevComputerMovementMode.UserChoice;
    if v11 then
        v9 = l_GameSettings_0.ComputerMovementMode;
    end;
    local v47 = v41();
    if v47 then
        v47:Enable();
    end;
    if v9 == Enum.ComputerMovementMode.ClickToMove then
        l_ClickToMoveController_0:Enable();
    end;
    v20.Keyboard:DisconnectEvents();
    v20.Keyboard.LocalPlayerChangedCon = l_LocalPlayer_0.Changed:connect(function(v48) --[[ Line: 293 ]]
        -- upvalues: v20 (ref)
        if v48 == "DevComputerMovementMode" then
            v20.Keyboard:RefreshControlStyle();
        end;
    end);
    v20.Keyboard.GameSettingsChangedCon = l_GameSettings_0.Changed:connect(function(v49) --[[ Line: 299 ]]
        -- upvalues: v20 (ref)
        if v49 == "ComputerMovementMode" then
            v20.Keyboard:RefreshControlStyle();
        end;
    end);
end;
v20.Keyboard.Enable = v50;
v20.Keyboard.DisconnectEvents = function(_) --[[ Line: 305 ]] --[[ Name: DisconnectEvents ]]
    -- upvalues: v20 (copy)
    if v20.Keyboard.LocalPlayerChangedCon then
        v20.Keyboard.LocalPlayerChangedCon:disconnect();
        v20.Keyboard.LocalPlayerChangedCon = nil;
    end;
    if v20.Keyboard.GameSettingsChangedCon then
        v20.Keyboard.GameSettingsChangedCon:disconnect();
        v20.Keyboard.GameSettingsChangedCon = nil;
    end;
end;
v50 = function(_) --[[ Line: 315 ]] --[[ Name: Disable ]]
    -- upvalues: v20 (copy), v41 (copy), v9 (ref), l_ClickToMoveController_0 (copy)
    v20.Keyboard:DisconnectEvents();
    local v53 = v41();
    if v53 then
        v53:Disable();
    end;
    if v9 == Enum.ComputerMovementMode.ClickToMove then
        l_ClickToMoveController_0:Disable();
    end;
end;
v20.Keyboard.Disable = v50;
v20.VRNavigation = {};
v20.VRNavigation.Enable = function(_) --[[ Line: 330 ]] --[[ Name: Enable ]]
    -- upvalues: l_VRNavigation_0 (copy)
    l_VRNavigation_0:Enable();
end;
v20.VRNavigation.Disable = function(_) --[[ Line: 334 ]] --[[ Name: Disable ]]
    -- upvalues: l_VRNavigation_0 (copy)
    l_VRNavigation_0:Disable();
end;
v50 = require(l_MasterControl_1:WaitForChild("VehicleController"));
local function v56() --[[ Line: 343 ]] --[[ Name: createTouchGuiContainer ]]
    -- upvalues: v12 (ref), l_PlayerGui_0 (copy), v13 (ref), l_Thumbstick_0 (copy), l_DPad_0 (copy), l_Thumbpad_0 (copy), l_TouchJump_0 (copy), l_DynamicThumbstick_0 (copy)
    if v12 then
        v12:Destroy();
    end;
    v12 = Instance.new("ScreenGui");
    v12.Name = "TouchGui";
    v12.ResetOnSpawn = false;
    v12.Parent = l_PlayerGui_0;
    v13 = Instance.new("Frame");
    v13.Name = "TouchControlFrame";
    v13.Size = UDim2.new(1, 0, 1, 0);
    v13.BackgroundTransparency = 1;
    v13.Parent = v12;
    l_Thumbstick_0:Create(v13);
    l_DPad_0:Create(v13);
    l_Thumbpad_0:Create(v13);
    l_TouchJump_0:Create(v13);
    l_DynamicThumbstick_0:Create(v13);
end;
l_LocalPlayer_0.Changed:connect(function(v57) --[[ Line: 366 ]]
    -- upvalues: v5 (ref), v21 (copy), v20 (copy), l_UserInputService_0 (copy)
    if v5 == Enum.UserInputType.Touch and v57 == "DevTouchMovementMode" then
        v21:SwitchTo(v20.Touch);
        return;
    else
        if l_UserInputService_0.KeyboardEnabled and v57 == "DevComputerMovementMode" then
            v21:SwitchTo(v20.Keyboard);
        end;
        return;
    end;
end);
l_GameSettings_0.Changed:connect(function(v58) --[[ Line: 374 ]]
    -- upvalues: v11 (ref), v9 (ref), l_GameSettings_0 (copy), v21 (copy), v20 (copy)
    if not v11 then
        return;
    else
        if v58 == "TouchMovementMode" or v58 == "ComputerMovementMode" then
            v9 = l_GameSettings_0[v58];
            if v58 == "TouchMovementMode" then
                v21:SwitchTo(v20.Touch);
                return;
            elseif v58 == "ComputerMovementMode" then
                v21:SwitchTo(v20.Keyboard);
            end;
        end;
        return;
    end;
end);
l_UserInputService_0.Changed:connect(function(v59) --[[ Line: 387 ]]
    -- upvalues: l_ModalEnabled_0 (ref), l_UserInputService_0 (copy), v5 (ref), v21 (copy), v20 (copy)
    if v59 == "ModalEnabled" then
        l_ModalEnabled_0 = l_UserInputService_0.ModalEnabled;
        if v5 == Enum.UserInputType.Touch then
            if v21.Current == v20.Touch and l_ModalEnabled_0 then
                v21:SwitchTo(nil);
                return;
            elseif v21.Current == nil and not l_ModalEnabled_0 then
                v21:SwitchTo(v20.Touch);
            end;
        end;
    end;
end);
v15 = l_MasterControl_0:GetClickToMoveFailStateChanged();
if v15 then
    v15.Event:connect(function(v60) --[[ Line: 404 ]]
        -- upvalues: v5 (ref), v19 (ref), v21 (copy)
        if v5 == Enum.UserInputType.Touch and v19 then
            if v60 then
                v21:SwitchTo(v19);
                return;
            else
                v21:SwitchTo(nil);
            end;
        end;
    end);
end;
local function v62(v61) --[[ Line: 415 ]]
    -- upvalues: v5 (ref), l_VRService_0 (copy), v21 (copy), v20 (copy)
    v5 = v61;
    if l_VRService_0.VREnabled then
        v21:SwitchTo(v20.VRNavigation);
        return;
    elseif v5 == Enum.UserInputType.Touch then
        v21:SwitchTo(v20.Touch);
        return;
    elseif v5 == Enum.UserInputType.Keyboard or v5 == Enum.UserInputType.MouseButton1 or v5 == Enum.UserInputType.MouseButton2 or v5 == Enum.UserInputType.MouseButton3 or v5 == Enum.UserInputType.MouseWheel or v5 == Enum.UserInputType.MouseMovement then
        v21:SwitchTo(v20.Keyboard);
        return;
    else
        if v5 == Enum.UserInputType.Gamepad1 or v5 == Enum.UserInputType.Gamepad2 or v5 == Enum.UserInputType.Gamepad3 or v5 == Enum.UserInputType.Gamepad4 then
            v21:SwitchTo(v20.Gamepad);
        end;
        return;
    end;
end;
if l_TouchEnabled_0 then
    v56();
end;
l_MasterControl_0:Init();
l_UserInputService_0.GamepadDisconnected:connect(function(_) --[[ Line: 446 ]]
    -- upvalues: l_UserInputService_0 (copy), l_VRService_0 (copy), v21 (copy), v20 (copy), l_TouchEnabled_0 (copy)
    if #l_UserInputService_0:GetConnectedGamepads() > 0 then
        return;
    else
        if not l_VRService_0.VREnabled then
            if l_UserInputService_0.KeyboardEnabled then
                v21:SwitchTo(v20.Keyboard);
                return;
            elseif l_TouchEnabled_0 then
                v21:SwitchTo(v20.Touch);
            end;
        end;
        return;
    end;
end);
l_UserInputService_0.GamepadConnected:connect(function(_) --[[ Line: 459 ]]
    -- upvalues: l_VRService_0 (copy), v21 (copy), v20 (copy)
    if not l_VRService_0.VREnabled then
        v21:SwitchTo(v20.Gamepad);
    end;
end);
v62(l_UserInputService_0:GetLastInputType());
l_UserInputService_0.LastInputTypeChanged:connect(v62);
l_VRService_0:GetPropertyChangedSignal("VREnabled"):Connect(function() --[[ Line: 468 ]]
    -- upvalues: l_VRService_0 (copy), v21 (copy), v20 (copy)
    if l_VRService_0.VREnabled then
        v21:SwitchTo(v20.VRNavigation);
    end;
end);
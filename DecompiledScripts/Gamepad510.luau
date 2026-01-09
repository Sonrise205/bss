local v0 = {};
local v1 = require(script.Parent);
local l_Players_0 = game:GetService("Players");
local _ = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local _ = game:GetService("StarterPlayer");
local _ = UserSettings().GameSettings;
local v8 = Vector3.new(0, 0, 0, 0);
local v9 = nil;
local v10 = nil;
local v11 = nil;
while not l_Players_0.LocalPlayer do
    wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
assignActivateGamepad = function() --[[ Line: 32 ]] --[[ Name: assignActivateGamepad ]]
    -- upvalues: l_UserInputService_0 (copy), v9 (ref)
    local l_l_UserInputService_0_ConnectedGamepads_0 = l_UserInputService_0:GetConnectedGamepads();
    if #l_l_UserInputService_0_ConnectedGamepads_0 > 0 then
        for v14 = 1, #l_l_UserInputService_0_ConnectedGamepads_0 do
            if v9 == nil then
                v9 = l_l_UserInputService_0_ConnectedGamepads_0[v14];
            elseif l_l_UserInputService_0_ConnectedGamepads_0[v14].Value < v9.Value then
                v9 = l_l_UserInputService_0_ConnectedGamepads_0[v14];
            end;
        end;
    end;
    if v9 == nil then
        v9 = Enum.UserInputType.Gamepad1;
    end;
end;
v0.Enable = function(_) --[[ Line: 50 ]] --[[ Name: Enable ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_UserInputService_0 (copy), v1 (copy), v8 (ref), v9 (ref), l_ContextActionService_0 (copy), v10 (ref), v11 (ref)
    local v16 = 0;
    local v17 = 0;
    local v18 = 0;
    local v19 = 0;
    local _ = l_LocalPlayer_0.Move;
    local l_GamepadSupports_0 = l_UserInputService_0.GamepadSupports;
    local function v25(_, v23, v24) --[[ Line: 59 ]]
        -- upvalues: v1 (ref), v8 (ref), v9 (ref)
        if v23 == Enum.UserInputState.Cancel then
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(0, 0, 0, 0);
            return;
        elseif v9 ~= v24.UserInputType then
            return;
        elseif v24.KeyCode ~= Enum.KeyCode.Thumbstick1 then
            return;
        elseif v24.Position.magnitude > 0.22 then
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(v24.Position.X, 0, -v24.Position.Y);
            v1:AddToPlayerMovement(v8);
            return;
        else
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(0, 0, 0, 0);
            return;
        end;
    end;
    local function v29(_, v27, v28) --[[ Line: 79 ]]
        -- upvalues: v1 (ref), v9 (ref)
        if v27 == Enum.UserInputState.Cancel then
            v1:SetIsJumping(false);
            return;
        elseif v9 ~= v28.UserInputType then
            return;
        elseif v28.KeyCode ~= Enum.KeyCode.ButtonA then
            return;
        else
            v1:SetIsJumping(v28.UserInputState == Enum.UserInputState.Begin);
            return;
        end;
    end;
    local _ = function(_) --[[ Line: 91 ]]
        -- upvalues: l_LocalPlayer_0 (ref), v1 (ref), v8 (ref), v18 (ref), v19 (ref), v16 (ref), v17 (ref)
        if l_LocalPlayer_0 and l_LocalPlayer_0.Character then
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(v18 + v19, 0, v16 + v17);
            v1:AddToPlayerMovement(v8);
        end;
    end;
    local function v36(_, v33, v34) --[[ Line: 99 ]]
        -- upvalues: v16 (ref), l_LocalPlayer_0 (ref), v1 (ref), v8 (ref), v18 (ref), v19 (ref), v17 (ref)
        if v33 == Enum.UserInputState.End then
            v16 = -1;
        elseif v33 == Enum.UserInputState.Begin or v33 == Enum.UserInputState.Cancel then
            v16 = 0;
        end;
        local _ = v34.UserInputType;
        if l_LocalPlayer_0 and l_LocalPlayer_0.Character then
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(v18 + v19, 0, v16 + v17);
            v1:AddToPlayerMovement(v8);
        end;
    end;
    local function v41(_, v38, v39) --[[ Line: 109 ]]
        -- upvalues: v17 (ref), l_LocalPlayer_0 (ref), v1 (ref), v8 (ref), v18 (ref), v19 (ref), v16 (ref)
        if v38 == Enum.UserInputState.End then
            v17 = 1;
        elseif v38 == Enum.UserInputState.Begin or v38 == Enum.UserInputState.Cancel then
            v17 = 0;
        end;
        local _ = v39.UserInputType;
        if l_LocalPlayer_0 and l_LocalPlayer_0.Character then
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(v18 + v19, 0, v16 + v17);
            v1:AddToPlayerMovement(v8);
        end;
    end;
    local function v46(_, v43, v44) --[[ Line: 119 ]]
        -- upvalues: v18 (ref), l_LocalPlayer_0 (ref), v1 (ref), v8 (ref), v19 (ref), v16 (ref), v17 (ref)
        if v43 == Enum.UserInputState.End then
            v18 = -1;
        elseif v43 == Enum.UserInputState.Begin or v43 == Enum.UserInputState.Cancel then
            v18 = 0;
        end;
        local _ = v44.UserInputType;
        if l_LocalPlayer_0 and l_LocalPlayer_0.Character then
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(v18 + v19, 0, v16 + v17);
            v1:AddToPlayerMovement(v8);
        end;
    end;
    local function v51(_, v48, v49) --[[ Line: 129 ]]
        -- upvalues: v19 (ref), l_LocalPlayer_0 (ref), v1 (ref), v8 (ref), v18 (ref), v16 (ref), v17 (ref)
        if v48 == Enum.UserInputState.End then
            v19 = 1;
        elseif v48 == Enum.UserInputState.Begin or v48 == Enum.UserInputState.Cancel then
            v19 = 0;
        end;
        local _ = v49.UserInputType;
        if l_LocalPlayer_0 and l_LocalPlayer_0.Character then
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(v18 + v19, 0, v16 + v17);
            v1:AddToPlayerMovement(v8);
        end;
    end;
    local function _() --[[ Line: 139 ]] --[[ Name: setActivateGamepad ]]
        assignActivateGamepad();
    end;
    l_ContextActionService_0:BindAction("JumpButton", v29, false, Enum.KeyCode.ButtonA);
    l_ContextActionService_0:BindAction("MoveThumbstick", v25, false, Enum.KeyCode.Thumbstick1);
    assignActivateGamepad();
    if not l_GamepadSupports_0(l_UserInputService_0, v9, Enum.KeyCode.Thumbstick1) then
        l_ContextActionService_0:BindAction("forwardDpad", v36, false, Enum.KeyCode.DPadUp);
        l_ContextActionService_0:BindAction("backwardDpad", v41, false, Enum.KeyCode.DPadDown);
        l_ContextActionService_0:BindAction("leftDpad", v46, false, Enum.KeyCode.DPadLeft);
        l_ContextActionService_0:BindAction("rightDpad", v51, false, Enum.KeyCode.DPadRight);
    end;
    v10 = l_UserInputService_0.GamepadDisconnected:connect(function(v53) --[[ Line: 169 ]]
        -- upvalues: v9 (ref), v1 (ref), v8 (ref)
        if v9 ~= v53 then
            return;
        else
            v1:AddToPlayerMovement(-v8);
            v8 = Vector3.new(0, 0, 0, 0);
            v9 = nil;
            assignActivateGamepad();
            return;
        end;
    end);
    v11 = l_UserInputService_0.GamepadConnected:connect(function(_) --[[ Line: 179 ]]
        -- upvalues: v9 (ref)
        if v9 == nil then
            assignActivateGamepad();
        end;
    end);
end;
v0.Disable = function(_) --[[ Line: 186 ]] --[[ Name: Disable ]]
    -- upvalues: l_ContextActionService_0 (copy), v9 (ref), v10 (ref), v11 (ref), v1 (copy), v8 (ref)
    l_ContextActionService_0:UnbindAction("forwardDpad");
    l_ContextActionService_0:UnbindAction("backwardDpad");
    l_ContextActionService_0:UnbindAction("leftDpad");
    l_ContextActionService_0:UnbindAction("rightDpad");
    l_ContextActionService_0:UnbindAction("MoveThumbstick");
    l_ContextActionService_0:UnbindAction("JumpButton");
    if v9 then
        l_ContextActionService_0:UnbindActivate(v9, Enum.KeyCode.ButtonR2);
    end;
    if v10 then
        v10:disconnect();
    end;
    if v11 then
        v11:disconnect();
    end;
    v9 = nil;
    v1:AddToPlayerMovement(-v8);
    v8 = Vector3.new(0, 0, 0, 0);
    v1:SetIsJumping(false);
end;
return v0;
local v0 = {};
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local v4 = require(script.Parent);
while not l_Players_0.LocalPlayer do
    wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v6 = nil;
local v7 = 0;
local v8 = 0;
local v9 = nil;
local v10 = nil;
local v11 = false;
local v12 = false;
local v13 = false;
local v14 = false;
local function v18(_, v16, _) --[[ Line: 39 ]] --[[ Name: onThrottleAccel ]]
    -- upvalues: v4 (copy), v7 (ref), v12 (ref), v11 (ref)
    v4:AddToPlayerMovement((Vector3.new(0, 0, -v7)));
    v7 = (not (v16 ~= Enum.UserInputState.End) or v12) and 0 or -1;
    v4:AddToPlayerMovement((Vector3.new(0, 0, v7)));
    v11 = not (v16 == Enum.UserInputState.End);
    if v16 == Enum.UserInputState.End and v12 then
        v7 = 1;
        v4:AddToPlayerMovement((Vector3.new(0, 0, v7)));
    end;
end;
local function v22(_, v20, _) --[[ Line: 50 ]] --[[ Name: onThrottleDeccel ]]
    -- upvalues: v4 (copy), v7 (ref), v11 (ref), v12 (ref)
    v4:AddToPlayerMovement((Vector3.new(0, 0, -v7)));
    v7 = (not (v20 ~= Enum.UserInputState.End) or v11) and 0 or 1;
    v4:AddToPlayerMovement((Vector3.new(0, 0, v7)));
    v12 = not (v20 == Enum.UserInputState.End);
    if v20 == Enum.UserInputState.End and v11 then
        v7 = -1;
        v4:AddToPlayerMovement((Vector3.new(0, 0, v7)));
    end;
end;
local function v26(_, v24, _) --[[ Line: 61 ]] --[[ Name: onSteerRight ]]
    -- upvalues: v4 (copy), v8 (ref), v14 (ref), v13 (ref)
    v4:AddToPlayerMovement((Vector3.new(-v8, 0, 0)));
    v8 = (not (v24 ~= Enum.UserInputState.End) or v14) and 0 or 1;
    v4:AddToPlayerMovement((Vector3.new(v8, 0, 0)));
    v13 = not (v24 == Enum.UserInputState.End);
    if v24 == Enum.UserInputState.End and v14 then
        v8 = -1;
        v4:AddToPlayerMovement((Vector3.new(v8, 0, 0)));
    end;
end;
local function v30(_, v28, _) --[[ Line: 72 ]] --[[ Name: onSteerLeft ]]
    -- upvalues: v4 (copy), v8 (ref), v13 (ref), v14 (ref)
    v4:AddToPlayerMovement((Vector3.new(-v8, 0, 0)));
    v8 = (not (v28 ~= Enum.UserInputState.End) or v13) and 0 or -1;
    v4:AddToPlayerMovement((Vector3.new(v8, 0, 0)));
    v14 = not (v28 == Enum.UserInputState.End);
    if v28 == Enum.UserInputState.End and v13 then
        v8 = 1;
        v4:AddToPlayerMovement((Vector3.new(v8, 0, 0)));
    end;
end;
local function v34() --[[ Line: 83 ]] --[[ Name: getHumanoid ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    local v31 = l_LocalPlayer_0 and l_LocalPlayer_0.Character;
    if v31 then
        for _, v33 in pairs(v31:GetChildren()) do
            if v33:IsA("Humanoid") then
                return v33;
            end;
        end;
    end;
end;
local function _(v35) --[[ Line: 94 ]] --[[ Name: getClosestFittingValue ]]
    if v35 > 0.5 then
        return 1;
    elseif v35 < -0.5 then
        return -1;
    else
        return 0;
    end;
end;
local function v41() --[[ Line: 103 ]] --[[ Name: onRenderStepped ]]
    -- upvalues: v6 (ref), v4 (copy), v7 (ref)
    if v6 then
        local l_v4_MoveVector_0 = v4:GetMoveVector();
        local _ = false;
        if pcall(function() --[[ Line: 107 ]]
            -- upvalues: v6 (ref), v7 (ref), l_v4_MoveVector_0 (copy)
            if not game:GetService("UserInputService"):GetGamepadConnected(Enum.UserInputType.Gamepad1) then

            end;
            v6.ThrottleFloat = -l_v4_MoveVector_0.z;
            v6.SteerFloat = l_v4_MoveVector_0.x;
        end) == false then
            if not game:GetService("UserInputService"):GetGamepadConnected(Enum.UserInputType.Gamepad1) then

            end;
            local l_v6_0 = v6;
            local v40 = -l_v4_MoveVector_0.z;
            l_v6_0.Throttle = v40 > 0.5 and 1 or v40 < -0.5 and -1 or 0;
            l_v6_0 = v6;
            v40 = l_v4_MoveVector_0.x;
            l_v6_0.Steer = v40 > 0.5 and 1 or v40 < -0.5 and -1 or 0;
        end;
    end;
end;
local function v44(v42, v43) --[[ Line: 127 ]] --[[ Name: onSeated ]]
    -- upvalues: v6 (ref), l_ContextActionService_0 (copy), v18 (copy), v22 (copy), v26 (copy), v30 (copy), l_RunService_0 (copy), v41 (copy), v10 (ref), v4 (copy), v8 (ref), v7 (ref)
    if v42 then
        if v43 and v43:IsA("VehicleSeat") then
            v6 = v43;
            l_ContextActionService_0:BindAction("throttleAccel", v18, false, Enum.KeyCode.ButtonR2);
            l_ContextActionService_0:BindAction("throttleDeccel", v22, false, Enum.KeyCode.ButtonL2);
            l_ContextActionService_0:BindAction("arrowSteerRight", v26, false, Enum.KeyCode.Right);
            l_ContextActionService_0:BindAction("arrowSteerLeft", v30, false, Enum.KeyCode.Left);
            if not pcall(function() --[[ Line: 137 ]]
                -- upvalues: l_RunService_0 (ref), v41 (ref)
                l_RunService_0:BindToRenderStep("VehicleControlStep", Enum.RenderPriority.Input.Value, v41);
            end) then
                if v10 then
                    return;
                else
                    v10 = l_RunService_0.RenderStepped:connect(v41);
                    return;
                end;
            end;
        end;
    else
        v6 = nil;
        l_ContextActionService_0:UnbindAction("throttleAccel");
        l_ContextActionService_0:UnbindAction("throttleDeccel");
        l_ContextActionService_0:UnbindAction("arrowSteerRight");
        l_ContextActionService_0:UnbindAction("arrowSteerLeft");
        v4:AddToPlayerMovement((Vector3.new(-v8, 0, -v7)));
        v7 = 0;
        v8 = 0;
        if not pcall(function() --[[ Line: 155 ]]
            -- upvalues: l_RunService_0 (ref)
            l_RunService_0:UnbindFromRenderStep("VehicleControlStep");
        end) and v10 then
            v10:disconnect();
            v10 = nil;
        end;
    end;
end;
local function v47(_) --[[ Line: 163 ]] --[[ Name: CharacterAdded ]]
    -- upvalues: v34 (copy), v9 (ref), v44 (copy)
    local v46 = v34();
    while not v46 do
        wait();
        v46 = v34();
    end;
    if v9 then
        v9:disconnect();
        v9 = nil;
    end;
    v9 = v46.Seated:connect(v44);
end;
if l_LocalPlayer_0.Character then
    v47(l_LocalPlayer_0.Character);
end;
l_LocalPlayer_0.CharacterAdded:connect(v47);
return v0;
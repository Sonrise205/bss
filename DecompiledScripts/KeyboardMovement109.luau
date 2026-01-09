local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local _ = game:GetService("StarterPlayer");
local _ = UserSettings().GameSettings;
local v5 = {};
while not l_Players_0.LocalPlayer do
    wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = nil;
local v12 = require(script.Parent);
local v13 = Vector3.new(0, 0, 0, 0);
local function v17() --[[ Line: 32 ]] --[[ Name: getHumanoid ]]
    -- upvalues: l_LocalPlayer_0 (copy), v7 (ref)
    local v14 = l_LocalPlayer_0 and l_LocalPlayer_0.Character;
    if v14 then
        if v7 and v7.Parent == v14 then
            return v7;
        else
            v7 = nil;
            for _, v16 in pairs(v14:GetChildren()) do
                if v16:IsA("Humanoid") then
                    v7 = v16;
                    return v7;
                end;
            end;
        end;
    end;
end;
v5.Enable = function(_) --[[ Line: 50 ]] --[[ Name: Enable ]]
    -- upvalues: l_UserInputService_0 (copy), v12 (copy), v13 (ref), l_ContextActionService_0 (copy), v17 (copy), v8 (ref), v9 (ref), v10 (ref), v11 (ref)
    if not l_UserInputService_0.KeyboardEnabled then
        return;
    else
        local v19 = 0;
        local v20 = 0;
        local v21 = 0;
        local v22 = 0;
        local function _(v23) --[[ Line: 60 ]]
            -- upvalues: v12 (ref), v13 (ref), v21 (ref), v22 (ref), v19 (ref), v20 (ref)
            if v23 == Enum.UserInputState.Cancel then
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(0, 0, 0, 0);
                return;
            else
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(v21 + v22, 0, v19 + v20);
                v12:AddToPlayerMovement(v13);
                return;
            end;
        end;
        local function v28(_, v26, _) --[[ Line: 71 ]]
            -- upvalues: v19 (ref), v12 (ref), v13 (ref), v21 (ref), v22 (ref), v20 (ref)
            if v26 == Enum.UserInputState.Begin then
                v19 = -1;
            elseif v26 == Enum.UserInputState.End or v26 == Enum.UserInputState.Cancel then
                v19 = 0;
            end;
            if v26 == Enum.UserInputState.Cancel then
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(0, 0, 0, 0);
                return;
            else
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(v21 + v22, 0, v19 + v20);
                v12:AddToPlayerMovement(v13);
                return;
            end;
        end;
        local function v32(_, v30, _) --[[ Line: 80 ]]
            -- upvalues: v20 (ref), v12 (ref), v13 (ref), v21 (ref), v22 (ref), v19 (ref)
            if v30 == Enum.UserInputState.Begin then
                v20 = 1;
            elseif v30 == Enum.UserInputState.End or v30 == Enum.UserInputState.Cancel then
                v20 = 0;
            end;
            if v30 == Enum.UserInputState.Cancel then
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(0, 0, 0, 0);
                return;
            else
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(v21 + v22, 0, v19 + v20);
                v12:AddToPlayerMovement(v13);
                return;
            end;
        end;
        local function v36(_, v34, _) --[[ Line: 89 ]]
            -- upvalues: v21 (ref), v12 (ref), v13 (ref), v22 (ref), v19 (ref), v20 (ref)
            if v34 == Enum.UserInputState.Begin then
                v21 = -1;
            elseif v34 == Enum.UserInputState.End or v34 == Enum.UserInputState.Cancel then
                v21 = 0;
            end;
            if v34 == Enum.UserInputState.Cancel then
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(0, 0, 0, 0);
                return;
            else
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(v21 + v22, 0, v19 + v20);
                v12:AddToPlayerMovement(v13);
                return;
            end;
        end;
        local function v40(_, v38, _) --[[ Line: 98 ]]
            -- upvalues: v22 (ref), v12 (ref), v13 (ref), v21 (ref), v19 (ref), v20 (ref)
            if v38 == Enum.UserInputState.Begin then
                v22 = 1;
            elseif v38 == Enum.UserInputState.End or v38 == Enum.UserInputState.Cancel then
                v22 = 0;
            end;
            if v38 == Enum.UserInputState.Cancel then
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(0, 0, 0, 0);
                return;
            else
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(v21 + v22, 0, v19 + v20);
                v12:AddToPlayerMovement(v13);
                return;
            end;
        end;
        local function v44(_, v42, _) --[[ Line: 107 ]]
            -- upvalues: v12 (ref)
            v12:SetIsJumping(v42 == Enum.UserInputState.Begin);
        end;
        l_ContextActionService_0:BindActionToInputTypes("forwardMovement", v28, false, Enum.PlayerActions.CharacterForward);
        l_ContextActionService_0:BindActionToInputTypes("backwardMovement", v32, false, Enum.PlayerActions.CharacterBackward);
        l_ContextActionService_0:BindActionToInputTypes("leftMovement", v36, false, Enum.PlayerActions.CharacterLeft);
        l_ContextActionService_0:BindActionToInputTypes("rightMovement", v40, false, Enum.PlayerActions.CharacterRight);
        l_ContextActionService_0:BindActionToInputTypes("jumpAction", v44, false, Enum.PlayerActions.CharacterJump);
        local function v49() --[[ Line: 119 ]] --[[ Name: onFocusReleased ]]
            -- upvalues: v17 (ref), v12 (ref), v13 (ref), v19 (ref), v20 (ref), v21 (ref), v22 (ref)
            if v17() then
                v12:AddToPlayerMovement(-v13);
                v13 = Vector3.new(0, 0, 0, 0);
                local v45 = 0;
                local v46 = 0;
                local v47 = 0;
                local v48 = 0;
                v19 = v45;
                v20 = v46;
                v21 = v47;
                v22 = v48;
                v12:SetIsJumping(false);
            end;
        end;
        local function v51(_) --[[ Line: 129 ]] --[[ Name: onTextFocusGained ]]
            -- upvalues: v12 (ref)
            v12:SetIsJumping(false);
        end;
        v8 = l_UserInputService_0.InputBegan:connect(function(v52, v53) --[[ Line: 133 ]]
            -- upvalues: v17 (ref), v12 (ref)
            if v52.KeyCode == Enum.KeyCode.Backspace and not v53 then
                local v54 = v17();
                if v54 and (v54.Sit or v54.PlatformStand) then
                    v12:DoJump();
                end;
            end;
        end);
        v9 = l_UserInputService_0.TextBoxFocusReleased:connect(v49);
        v10 = l_UserInputService_0.TextBoxFocused:connect(v51);
        v11 = l_UserInputService_0.WindowFocusReleased:connect(v49);
        return;
    end;
end;
v5.Disable = function(_) --[[ Line: 148 ]] --[[ Name: Disable ]]
    -- upvalues: l_ContextActionService_0 (copy), v8 (ref), v9 (ref), v10 (ref), v11 (ref), v12 (copy), v13 (ref)
    l_ContextActionService_0:UnbindAction("forwardMovement");
    l_ContextActionService_0:UnbindAction("backwardMovement");
    l_ContextActionService_0:UnbindAction("leftMovement");
    l_ContextActionService_0:UnbindAction("rightMovement");
    l_ContextActionService_0:UnbindAction("jumpAction");
    if v8 then
        v8:disconnect();
        v8 = nil;
    end;
    if v9 then
        v9:disconnect();
        v9 = nil;
    end;
    if v10 then
        v10:disconnect();
        v10 = nil;
    end;
    if v11 then
        v11:disconnect();
        v11 = nil;
    end;
    v12:AddToPlayerMovement(-v13);
    v13 = Vector3.new(0, 0, 0, 0);
    v12:SetIsJumping(false);
end;
return v5;
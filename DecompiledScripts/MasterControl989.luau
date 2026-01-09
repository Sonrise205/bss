local l_Jumping_0 = Enum.HumanoidStateType.Jumping;
local l_Freefall_0 = Enum.HumanoidStateType.Freefall;
local l_Landed_0 = Enum.HumanoidStateType.Landed;
local v3 = {
    ControlState = nil, 
    TouchJumpModule = nil
};
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
while not l_Players_0.LocalPlayer do
    l_Players_0.PlayerAdded:wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_Character_0 = l_LocalPlayer_0.Character;
local v8 = nil;
local v9 = false;
local v10 = Vector3.new(0, 0, 0, 0);
local v11 = true;
local v12 = true;
local l_BindableEvent_0 = Instance.new("BindableEvent");
l_BindableEvent_0.Name = "ClickToMoveFailStateChanged";
v3.GetHumanoid = function(_) --[[ Line: 41 ]] --[[ Name: GetHumanoid ]]
    -- upvalues: l_Character_0 (ref), v8 (ref)
    if l_Character_0 then
        if v8 then
            return v8;
        else
            v8 = l_Character_0:FindFirstChildOfClass("Humanoid");
            return v8;
        end;
    else
        return;
    end;
end;
local v15 = nil;
local v16 = nil;
local function v19(v17) --[[ Line: 54 ]] --[[ Name: characterAdded ]]
    -- upvalues: v15 (ref), v16 (ref), l_Character_0 (ref), v8 (ref)
    if v15 then
        v15:disconnect();
    end;
    if v16 then
        v16:disconnect();
    end;
    l_Character_0 = v17;
    v8 = l_Character_0:FindFirstChildOfClass("Humanoid");
    v15 = v17.AncestryChanged:connect(function() --[[ Line: 65 ]]
        -- upvalues: v17 (copy), l_Character_0 (ref)
        if v17.Parent == nil then
            l_Character_0 = nil;
            return;
        else
            l_Character_0 = v17;
            return;
        end;
    end);
    v16 = v17.ChildRemoved:connect(function(v18) --[[ Line: 73 ]]
        -- upvalues: v8 (ref)
        if v18 == v8 then
            v8 = nil;
        end;
    end);
end;
if l_Character_0 then
    v19(l_Character_0);
end;
l_LocalPlayer_0.CharacterAdded:connect(v19);
local l_GetHumanoid_0 = v3.GetHumanoid;
local l_Move_0 = l_LocalPlayer_0.Move;
local function v24() --[[ Line: 88 ]]
    -- upvalues: v12 (ref), l_GetHumanoid_0 (copy), v11 (ref), v9 (ref), l_Jumping_0 (copy), l_Freefall_0 (copy), l_Landed_0 (copy), l_Move_0 (copy), l_LocalPlayer_0 (copy), v10 (ref)
    if not v12 then
        return;
    else
        local v22 = l_GetHumanoid_0();
        if not v22 then
            return;
        else
            if v11 and v9 and not v22.PlatformStand then
                local l_v22_State_0 = v22:GetState();
                if l_v22_State_0 ~= l_Jumping_0 and l_v22_State_0 ~= l_Freefall_0 and l_v22_State_0 ~= l_Landed_0 then
                    v22.Jump = v9;
                end;
            end;
            l_Move_0(l_LocalPlayer_0, v10, true);
            return;
        end;
    end;
end;
v3.Init = function(_) --[[ Line: 106 ]] --[[ Name: Init ]]
    -- upvalues: l_RunService_0 (copy), v24 (copy)
    l_RunService_0:BindToRenderStep("MasterControlStep", Enum.RenderPriority.Input.Value, v24);
end;
v3.Enable = function(v26) --[[ Line: 110 ]] --[[ Name: Enable ]]
    -- upvalues: v12 (ref), v11 (ref)
    v12 = true;
    v11 = true;
    if v26.ControlState.Current then
        v26.ControlState.Current:Enable();
    end;
end;
v3.Disable = function(v27) --[[ Line: 119 ]] --[[ Name: Disable ]]
    -- upvalues: v24 (copy), v9 (ref), v12 (ref)
    if v27.ControlState.Current then
        v27.ControlState.Current:Disable();
    end;
    v24();
    v9 = false;
    v12 = false;
end;
v3.EnableJump = function(v28) --[[ Line: 134 ]] --[[ Name: EnableJump ]]
    -- upvalues: v11 (ref), v12 (ref)
    v11 = true;
    if v12 and v28.ControlState:IsTouchJumpModuleUsed() then
        v28.TouchJumpModule:Enable();
    end;
end;
v3.DisableJump = function(v29) --[[ Line: 141 ]] --[[ Name: DisableJump ]]
    -- upvalues: v11 (ref)
    v11 = false;
    if v29.ControlState:IsTouchJumpModuleUsed() then
        v29.TouchJumpModule:Disable();
    end;
end;
v3.AddToPlayerMovement = function(_, v31) --[[ Line: 148 ]] --[[ Name: AddToPlayerMovement ]]
    -- upvalues: v10 (ref)
    v10 = Vector3.new(v10.X + v31.X, v10.Y + v31.Y, v10.Z + v31.Z);
end;
v3.GetMoveVector = function(_) --[[ Line: 152 ]] --[[ Name: GetMoveVector ]]
    -- upvalues: v10 (ref)
    return v10;
end;
v3.SetIsJumping = function(v33, v34) --[[ Line: 156 ]] --[[ Name: SetIsJumping ]]
    -- upvalues: v11 (ref), v9 (ref)
    if not v11 then
        return;
    else
        v9 = v34;
        local l_v33_Humanoid_0 = v33:GetHumanoid();
        if l_v33_Humanoid_0 and not l_v33_Humanoid_0.PlatformStand then
            l_v33_Humanoid_0.Jump = v9;
        end;
        return;
    end;
end;
v3.DoJump = function(v36) --[[ Line: 165 ]] --[[ Name: DoJump ]]
    -- upvalues: v11 (ref)
    if not v11 then
        return;
    else
        local l_v36_Humanoid_0 = v36:GetHumanoid();
        if l_v36_Humanoid_0 then
            l_v36_Humanoid_0.Jump = true;
        end;
        return;
    end;
end;
v3.GetClickToMoveFailStateChanged = function(_) --[[ Line: 173 ]] --[[ Name: GetClickToMoveFailStateChanged ]]
    -- upvalues: l_BindableEvent_0 (copy)
    return l_BindableEvent_0;
end;
return v3;
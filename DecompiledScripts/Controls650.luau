local v0 = require(game.ReplicatedStorage.Events);
local v1 = require(game.ReplicatedStorage.Parachutes);
local l_UserInputService_0 = game:GetService("UserInputService");
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local v4 = nil;
local v5 = nil;
local v6 = false;
local v7 = false;
local v8 = nil;
local v9 = require(game.ReplicatedStorage.ClientStatCache);
local function _(v10) --[[ Line: 25 ]] --[[ Name: getParachuteModel ]]
    -- upvalues: v9 (copy)
    local v11 = v9:Get("EquippedParachute");
    if v11 == "None" then
        return nil;
    else
        local l_Character_0 = v10.Character;
        if l_Character_0 == nil then
            return nil;
        else
            return l_Character_0:FindFirstChild(v11), v11;
        end;
    end;
end;
local v14 = 0;
local v15 = 0;
local v16 = nil;
local function _(v17) --[[ Line: 46 ]] --[[ Name: destroyParachuteController ]]
    -- upvalues: v16 (ref)
    v16 = nil;
    local l_SteeringVelocity_0 = v17.PrimaryPart:FindFirstChild("SteeringVelocity");
    if l_SteeringVelocity_0 then
        l_SteeringVelocity_0:Destroy();
        l_SteeringVelocity_0 = nil;
    end;
end;
local function v36(v20, v21, v22) --[[ Line: 55 ]] --[[ Name: parachuteControl ]]
    -- upvalues: v16 (ref), v1 (copy)
    local l_EquippedParachute_0 = v21.EquippedParachute;
    if l_EquippedParachute_0 == nil or l_EquippedParachute_0 == "None" then
        return;
    else
        local l_Character_1 = v20.Character;
        if not l_Character_1 then
            return;
        else
            local l_Humanoid_0 = l_Character_1:FindFirstChildOfClass("Humanoid");
            if not l_Humanoid_0 then
                return;
            else
                if not l_Humanoid_0:FindFirstChild("InitiatedStateChange") then
                    local l_BoolValue_0 = Instance.new("BoolValue");
                    l_BoolValue_0.Name = "InitiatedStateChange";
                    l_BoolValue_0.Parent = l_Humanoid_0;
                    l_Humanoid_0.StateChanged:connect(function(_, v28) --[[ Line: 74 ]]
                        -- upvalues: l_Character_1 (copy), v16 (ref)
                        if v28 ~= Enum.HumanoidStateType.Freefall and v28 ~= Enum.HumanoidStateType.Jumping then
                            local l_l_Character_1_0 = l_Character_1;
                            v16 = nil;
                            local l_SteeringVelocity_1 = l_l_Character_1_0.PrimaryPart:FindFirstChild("SteeringVelocity");
                            if l_SteeringVelocity_1 then
                                l_SteeringVelocity_1:Destroy();
                                l_SteeringVelocity_1 = nil;
                            end;
                        end;
                    end);
                end;
                if v22 == "Close" then
                    v16 = nil;
                    local l_SteeringVelocity_2 = l_Character_1.PrimaryPart:FindFirstChild("SteeringVelocity");
                    if l_SteeringVelocity_2 then
                        l_SteeringVelocity_2:Destroy();
                        l_SteeringVelocity_2 = nil;
                    end;
                    return;
                else
                    if v22 == "Open" then
                        v16 = v1.Get(v21.EquippedParachute);
                        local l_SteeringVelocity_3 = l_Character_1.PrimaryPart:FindFirstChild("SteeringVelocity");
                        if not l_SteeringVelocity_3 then
                            l_SteeringVelocity_3 = Instance.new("BodyVelocity");
                            l_SteeringVelocity_3.Name = "SteeringVelocity";
                            l_SteeringVelocity_3.Velocity = Vector3.new();
                            l_SteeringVelocity_3.MaxForce = Vector3.new(99999, 99999, 99999, 0);
                            l_SteeringVelocity_3.P = 1250;
                            l_SteeringVelocity_3.Parent = l_Character_1.PrimaryPart;
                        end;
                        do
                            local l_l_SteeringVelocity_3_0 = l_SteeringVelocity_3;
                            spawn(function() --[[ Line: 111 ]]
                                -- upvalues: v16 (ref), l_l_SteeringVelocity_3_0 (ref), l_Character_1 (copy)
                                while wait(0.1) and v16 ~= nil and l_l_SteeringVelocity_3_0 ~= nil do
                                    if l_Character_1.PrimaryPart then
                                        local l_l_Character_1_PrimaryPartCFrame_0 = l_Character_1:GetPrimaryPartCFrame();
                                        if l_l_Character_1_PrimaryPartCFrame_0 then
                                            local v35 = l_l_Character_1_PrimaryPartCFrame_0.lookVector * v16.Speed;
                                            l_l_SteeringVelocity_3_0.Velocity = Vector3.new(v35.X, v16.Float, v35.Z);
                                        end;
                                    end;
                                end;
                            end);
                        end;
                    end;
                    return;
                end;
            end;
        end;
    end;
end;
onJumpRequest = function() --[[ Line: 177 ]] --[[ Name: onJumpRequest ]]
    -- upvalues: v4 (ref), v5 (ref), v14 (ref), v15 (ref), v6 (ref), v9 (copy), v16 (ref), v36 (copy), l_LocalPlayer_0 (copy), v0 (copy)
    if not v4 or not v5 or not v4:IsDescendantOf(workspace) or v5:GetState() == Enum.HumanoidStateType.Dead then
        return;
    else
        v14 = v14 + 1;
        if tick() - v15 < 0.15 then
            return;
        else
            if v6 and v14 > 1 then
                local v37 = v9:Get();
                local l_EquippedParachute_1 = v37.EquippedParachute;
                if l_EquippedParachute_1 and l_EquippedParachute_1 ~= "None" then
                    local v39 = nil;
                    v39 = v16 and "Close" or "Open";
                    v36(l_LocalPlayer_0, v37, v39);
                    v0.ClientCall("ParachuteCommand", v39);
                    v15 = tick();
                end;
            end;
            return;
        end;
    end;
end;
local function v47(v40) --[[ Line: 225 ]] --[[ Name: characterAdded ]]
    -- upvalues: v4 (ref), v5 (ref), v7 (ref), v6 (ref), v8 (ref), l_LocalPlayer_0 (copy), v9 (copy), v0 (copy), v14 (ref)
    v4 = v40;
    v5 = v40:WaitForChild("Humanoid");
    v7 = false;
    v6 = false;
    v8 = v5.JumpPower;
    v5.StateChanged:connect(function(_, v42) --[[ Line: 232 ]]
        -- upvalues: v6 (ref), l_LocalPlayer_0 (ref), v9 (ref), v0 (ref), v14 (ref)
        if v42 ~= Enum.HumanoidStateType.Freefall and v42 ~= Enum.HumanoidStateType.Jumping then
            if v6 then
                v6 = false;
                local l_l_LocalPlayer_0_0 = l_LocalPlayer_0;
                local v44 = v9:Get("EquippedParachute");
                local v45;
                if v44 == "None" then
                    v45 = nil;
                else
                    local l_Character_2 = l_l_LocalPlayer_0_0.Character;
                    v45 = if l_Character_2 == nil then nil else l_Character_2:FindFirstChild(v44);
                end;
                if v45 then
                    v0.ClientCall("ParachuteCommand", "Close");
                end;
            end;
            v14 = 0;
            return;
        else
            if v42 == Enum.HumanoidStateType.Freefall then
                wait(0.2);
                v6 = true;
            end;
            return;
        end;
    end);
end;
if l_LocalPlayer_0.Character then
    local l_Character_3 = l_LocalPlayer_0.Character;
    v4 = l_Character_3;
    v5 = l_Character_3:WaitForChild("Humanoid");
    v7 = false;
    v6 = false;
    v8 = v5.JumpPower;
    v5.StateChanged:connect(function(_, v50) --[[ Line: 232 ]]
        -- upvalues: v6 (ref), l_LocalPlayer_0 (copy), v9 (copy), v0 (copy), v14 (ref)
        if v50 ~= Enum.HumanoidStateType.Freefall and v50 ~= Enum.HumanoidStateType.Jumping then
            if v6 then
                v6 = false;
                local l_l_LocalPlayer_0_1 = l_LocalPlayer_0;
                local v52 = v9:Get("EquippedParachute");
                local v53;
                if v52 == "None" then
                    v53 = nil;
                else
                    local l_Character_4 = l_l_LocalPlayer_0_1.Character;
                    v53 = if l_Character_4 == nil then nil else l_Character_4:FindFirstChild(v52);
                end;
                if v53 then
                    v0.ClientCall("ParachuteCommand", "Close");
                end;
            end;
            v14 = 0;
            return;
        else
            if v50 == Enum.HumanoidStateType.Freefall then
                wait(0.2);
                v6 = true;
            end;
            return;
        end;
    end);
end;
l_LocalPlayer_0.CharacterAdded:connect(v47);
l_UserInputService_0.JumpRequest:connect(onJumpRequest);
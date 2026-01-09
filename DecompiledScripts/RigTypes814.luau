local v0 = {};
local function _(v1) --[[ Line: 7 ]] --[[ Name: find ]]
    return function(v2) --[[ Line: 8 ]]
        -- upvalues: v1 (copy)
        return function(v3) --[[ Line: 9 ]]
            -- upvalues: v1 (ref), v2 (copy)
            local l_v1_FirstChild_0 = v1:FindFirstChild(v2[1]);
            local l_v1_FirstChild_1 = v1:FindFirstChild(v3[1]);
            if l_v1_FirstChild_0 and l_v1_FirstChild_1 then
                local l_l_v1_FirstChild_0_FirstChild_0 = l_v1_FirstChild_0:FindFirstChild(v2[2]);
                local l_l_v1_FirstChild_1_FirstChild_0 = l_v1_FirstChild_1:FindFirstChild(v3[2]);
                if l_l_v1_FirstChild_0_FirstChild_0 and l_l_v1_FirstChild_1_FirstChild_0 and l_l_v1_FirstChild_0_FirstChild_0:IsA("Attachment") and l_l_v1_FirstChild_1_FirstChild_0:IsA("Attachment") then
                    return {
                        l_l_v1_FirstChild_0_FirstChild_0, 
                        l_l_v1_FirstChild_1_FirstChild_0
                    };
                end;
            end;
        end;
    end;
end;
v0.GetAttachments = function(_, v10, v11) --[[ Line: 24 ]] --[[ Name: GetAttachments ]]
    local function v18(v12) --[[ Line: 8 ]]
        -- upvalues: v10 (copy)
        return function(v13) --[[ Line: 9 ]]
            -- upvalues: v10 (ref), v12 (copy)
            local l_v10_FirstChild_0 = v10:FindFirstChild(v12[1]);
            local l_v10_FirstChild_1 = v10:FindFirstChild(v13[1]);
            if l_v10_FirstChild_0 and l_v10_FirstChild_1 then
                local l_l_v10_FirstChild_0_FirstChild_0 = l_v10_FirstChild_0:FindFirstChild(v12[2]);
                local l_l_v10_FirstChild_1_FirstChild_0 = l_v10_FirstChild_1:FindFirstChild(v13[2]);
                if l_l_v10_FirstChild_0_FirstChild_0 and l_l_v10_FirstChild_1_FirstChild_0 and l_l_v10_FirstChild_0_FirstChild_0:IsA("Attachment") and l_l_v10_FirstChild_1_FirstChild_0:IsA("Attachment") then
                    return {
                        l_l_v10_FirstChild_0_FirstChild_0, 
                        l_l_v10_FirstChild_1_FirstChild_0
                    };
                end;
            end;
        end;
    end;
    if v11.RigType == Enum.HumanoidRigType.R6 then
        local v19 = nil;
        local l_Torso_0 = v10:FindFirstChild("Torso");
        if l_Torso_0 then
            v19 = "Torso";
        else
            v19 = "HumanoidRootPart";
            v10:FindFirstChild("HumanoidRootPart");
        end;
        local l_Attachment_0 = Instance.new("Attachment");
        l_Attachment_0.Name = "RagdollRightLegAttachment";
        l_Attachment_0.Position = Vector3.new(0, 1, 0, 0);
        l_Attachment_0.Parent = v10:FindFirstChild("Right Leg");
        local l_Attachment_1 = Instance.new("Attachment");
        l_Attachment_1.Name = "RagdollLeftLegAttachment";
        l_Attachment_1.Position = Vector3.new(0, 1, 0, 0);
        l_Attachment_1.Parent = v10:FindFirstChild("Left Leg");
        local l_Attachment_2 = Instance.new("Attachment");
        l_Attachment_2.Name = "RagdollTorsoLeftAttachment";
        l_Attachment_2.Position = Vector3.new(-0.5, -1, 0, 0);
        l_Attachment_2.Parent = l_Torso_0;
        local l_Attachment_3 = Instance.new("Attachment");
        l_Attachment_3.Name = "RagdollTorsoRightAttachment";
        l_Attachment_3.Position = Vector3.new(0.5, -1, 0, 0);
        l_Attachment_3.Parent = l_Torso_0;
        return {
            HumanoidRootPart = v18({
                "HumanoidRootPart", 
                "RootAttachment"
            })({
                v19, 
                "BodyFrontAttachment"
            }), 
            Head = v18({
                v19, 
                "NeckAttachment"
            })({
                "Head", 
                "FaceCenterAttachment"
            }), 
            ["Left Arm"] = v18({
                v19, 
                "LeftCollarAttachment"
            })({
                "Left Arm", 
                "LeftShoulderAttachment"
            }), 
            ["Right Arm"] = v18({
                v19, 
                "RightCollarAttachment"
            })({
                "Right Arm", 
                "RightShoulderAttachment"
            }), 
            ["Left Leg"] = {
                l_Attachment_2, 
                l_Attachment_1
            }, 
            ["Right Leg"] = {
                l_Attachment_3, 
                l_Attachment_0
            }
        };
    elseif v11.RigType == Enum.HumanoidRigType.R15 then
        return {
            Head = v18({
                "UpperTorso", 
                "NeckRigAttachment"
            })({
                "Head", 
                "NeckRigAttachment"
            }), 
            LowerTorso = v18({
                "UpperTorso", 
                "WaistRigAttachment"
            })({
                "LowerTorso", 
                "RootRigAttachment"
            }), 
            LeftUpperArm = v18({
                "UpperTorso", 
                "LeftShoulderRigAttachment"
            })({
                "LeftUpperArm", 
                "LeftShoulderRigAttachment"
            }), 
            LeftLowerArm = v18({
                "LeftUpperArm", 
                "LeftElbowRigAttachment"
            })({
                "LeftLowerArm", 
                "LeftElbowRigAttachment"
            }), 
            LeftHand = v18({
                "LeftLowerArm", 
                "LeftWristRigAttachment"
            })({
                "LeftHand", 
                "LeftWristRigAttachment"
            }), 
            RightUpperArm = v18({
                "UpperTorso", 
                "RightShoulderRigAttachment"
            })({
                "RightUpperArm", 
                "RightShoulderRigAttachment"
            }), 
            RightLowerArm = v18({
                "RightUpperArm", 
                "RightElbowRigAttachment"
            })({
                "RightLowerArm", 
                "RightElbowRigAttachment"
            }), 
            RightHand = v18({
                "RightLowerArm", 
                "RightWristRigAttachment"
            })({
                "RightHand", 
                "RightWristRigAttachment"
            }), 
            LeftUpperLeg = v18({
                "LowerTorso", 
                "LeftHipRigAttachment"
            })({
                "LeftUpperLeg", 
                "LeftHipRigAttachment"
            }), 
            LeftLowerLeg = v18({
                "LeftUpperLeg", 
                "LeftKneeRigAttachment"
            })({
                "LeftLowerLeg", 
                "LeftKneeRigAttachment"
            }), 
            LeftFoot = v18({
                "LeftLowerLeg", 
                "LeftAnkleRigAttachment"
            })({
                "LeftFoot", 
                "LeftAnkleRigAttachment"
            }), 
            RightUpperLeg = v18({
                "LowerTorso", 
                "RightHipRigAttachment"
            })({
                "RightUpperLeg", 
                "RightHipRigAttachment"
            }), 
            RightLowerLeg = v18({
                "RightUpperLeg", 
                "RightKneeRigAttachment"
            })({
                "RightLowerLeg", 
                "RightKneeRigAttachment"
            }), 
            RightFoot = v18({
                "RightLowerLeg", 
                "RightAnkleRigAttachment"
            })({
                "RightFoot", 
                "RightAnkleRigAttachment"
            })
        };
    else
        return {};
    end;
end;
return v0;
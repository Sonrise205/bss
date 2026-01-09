local v0 = {};
local v1 = {
    CUSTOM = 1, 
    LIMBS = 2, 
    MOVEMENT = 3, 
    CORNERS = 4, 
    CIRCLE1 = 5, 
    CIRCLE2 = 6, 
    LIMBMOVE = 7, 
    SMART_CIRCLE = 8, 
    CHAR_OUTLINE = 9
};
v0.MODE = v1;
local l_SMART_CIRCLE_0 = v1.SMART_CIRCLE;
local v3 = {
    Head = true, 
    ["Left Arm"] = true, 
    ["Right Arm"] = true, 
    ["Left Leg"] = true, 
    ["Right Leg"] = true, 
    LeftLowerArm = true, 
    RightLowerArm = true, 
    LeftUpperLeg = true, 
    RightUpperLeg = true
};
local v4 = {
    Vector3.new(1, 1, -1, 0), 
    Vector3.new(1, -1, -1, 0), 
    Vector3.new(-1, -1, -1, 0), 
    (Vector3.new(-1, 1, -1, 0))
};
local _ = game:GetService("RunService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = nil;
local v12 = nil;
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = {};
local v17 = {};
local v18 = {};
local _ = math.min;
local l_max_0 = math.max;
local l_cos_0 = math.cos;
local l_sin_0 = math.sin;
local l_new_0 = Vector3.new;
local function v30(v24, ...) --[[ Line: 103 ]] --[[ Name: AssertTypes ]]
    local v25 = {};
    local v26 = "";
    for _, v28 in pairs({
        ...
    }) do
        v25[v28] = true;
        v26 = v26 .. (v26 == "" and "" or " or ") .. v28;
    end;
    local v29 = type(v24);
    assert(v25[v29], v26 .. " type expected, got: " .. v29);
end;
local function v34(v31) --[[ Line: 118 ]] --[[ Name: LimbBehavior ]]
    -- upvalues: v18 (ref)
    for v32, _ in pairs(v18) do
        v31[#v31 + 1] = v32.Position;
    end;
end;
local function v41(v35) --[[ Line: 124 ]] --[[ Name: MoveBehavior ]]
    -- upvalues: v9 (ref), l_new_0 (copy)
    for v36 = 1, 3 do
        local l_Position_0 = v9.Position;
        local l_Velocity_0 = v9.Velocity;
        local v39 = l_new_0(l_Velocity_0.X, 0, l_Velocity_0.Z).Magnitude / 2;
        local v40 = (v36 - 1) * v9.CFrame.lookVector * v39;
        v35[#v35 + 1] = l_Position_0 + v40;
    end;
end;
local function v48(v42) --[[ Line: 133 ]] --[[ Name: CornerBehavior ]]
    -- upvalues: v9 (ref), v8 (ref), v4 (copy)
    local l_CFrame_0 = v9.CFrame;
    local l_p_0 = l_CFrame_0.p;
    local v45 = l_CFrame_0 - l_p_0;
    local v46 = v8:GetExtentsSize() / 2;
    v42[#v42 + 1] = l_p_0;
    for v47 = 1, #v4 do
        v42[#v42 + 1] = l_p_0 + v45 * (v46 * v4[v47]);
    end;
end;
local function v55(v49) --[[ Line: 144 ]] --[[ Name: CircleBehavior ]]
    -- upvalues: v12 (ref), v1 (copy), v9 (ref), v7 (ref), l_cos_0 (copy), l_sin_0 (copy), l_new_0 (copy)
    local v50 = nil;
    if v12 == v1.CIRCLE1 then
        v50 = v9.CFrame;
    else
        local l_CoordinateFrame_0 = v7.CoordinateFrame;
        v50 = l_CoordinateFrame_0 - l_CoordinateFrame_0.p + v9.Position;
    end;
    v49[#v49 + 1] = v50.p;
    for v52 = 0, 9 do
        local v53 = 0.6283185307179586 * v52;
        local v54 = 3 * l_new_0(l_cos_0(v53), l_sin_0(v53), 0);
        v49[#v49 + 1] = v50 * v54;
    end;
end;
local function v59(v56) --[[ Line: 160 ]] --[[ Name: LimbMoveBehavior ]]
    -- upvalues: v18 (ref), v41 (copy)
    for v57, _ in pairs(v18) do
        v56[#v56 + 1] = v57.Position;
    end;
    v41(v56);
end;
local function v72(v60) --[[ Line: 165 ]] --[[ Name: CharacterOutlineBehavior ]]
    -- upvalues: v10 (ref), v11 (ref), v7 (ref), l_new_0 (copy), v9 (ref), l_cos_0 (copy), l_sin_0 (copy), l_max_0 (copy)
    local l_unit_0 = v10.CFrame.upVector.unit;
    local l_unit_1 = v10.CFrame.rightVector.unit;
    v60[#v60 + 1] = v10.CFrame.p;
    v60[#v60 + 1] = v10.CFrame.p + l_unit_0;
    v60[#v60 + 1] = v10.CFrame.p - l_unit_0;
    v60[#v60 + 1] = v10.CFrame.p + l_unit_1;
    v60[#v60 + 1] = v10.CFrame.p - l_unit_1;
    if v11 then
        v60[#v60 + 1] = v11.CFrame.p;
    end;
    local v63 = CFrame.new(Vector3.new(0, 0, 0, 0), (l_new_0(v7.CoordinateFrame.lookVector.X, 0, v7.CoordinateFrame.lookVector.Z)));
    local v64 = v10 and v10.Position or v9.Position;
    local v65 = {
        v10
    };
    if v11 then
        v65[#v65 + 1] = v11;
    end;
    for v66 = 1, 24 do
        local v67 = 6.283185307179586 * v66 / 24;
        local v68 = v63 * (3 * l_new_0(l_cos_0(v67), l_sin_0(v67), 0));
        v68 = l_new_0(v68.X, l_max_0(v68.Y, -2.25), v68.Z);
        local v69 = Ray.new(v64 + v68, -3 * v68);
        local l_PartOnRayWithWhitelist_0, v71 = game.Workspace:FindPartOnRayWithWhitelist(v69, v65, false, false);
        if l_PartOnRayWithWhitelist_0 then
            v60[#v60 + 1] = v71 + 0.2 * (v64 - v71).unit;
        end;
    end;
end;
local function _(v73, v74, v75, v76, v77, v78, v79, v80, v81) --[[ Line: 205 ]] --[[ Name: Det3x3 ]]
    return v73 * (v77 * v81 - v78 * v80) - v74 * (v76 * v81 - v78 * v79) + v75 * (v76 * v80 - v77 * v79);
end;
local function v101(v83, v84, v85, v86) --[[ Line: 213 ]] --[[ Name: RayIntersection ]]
    local v87 = v84:Cross(v86);
    local v88 = v85.x - v83.x;
    local v89 = v85.y - v83.y;
    local v90 = v85.z - v83.z;
    local l_x_0 = v84.x;
    local v92 = -v86.x;
    local l_x_1 = v87.x;
    local l_y_0 = v84.y;
    local v95 = -v86.y;
    local l_y_1 = v87.y;
    local l_z_0 = v84.z;
    local v98 = -v86.z;
    local l_z_1 = v87.z;
    local v100 = l_x_0 * (v95 * l_z_1 - l_y_1 * v98) - v92 * (l_y_0 * l_z_1 - l_y_1 * l_z_0) + l_x_1 * (l_y_0 * v98 - v95 * l_z_0);
    if v100 == 0 then
        return (Vector3.new(0, 0, 0, 0));
    else
        l_x_1 = -v86.x;
        l_y_0 = v87.x;
        v95 = -v86.y;
        l_y_1 = v87.y;
        l_z_0 = -v86.z;
        v98 = v87.z;
        l_x_0 = (v88 * (v95 * v98 - l_y_1 * l_z_0) - l_x_1 * (v89 * v98 - l_y_1 * v90) + l_y_0 * (v89 * l_z_0 - v95 * v90)) / v100;
        l_y_0 = v84.x;
        v95 = v87.x;
        l_y_1 = v84.y;
        l_z_0 = v87.y;
        v98 = v84.z;
        l_z_1 = v87.z;
        v92 = (l_y_0 * (v89 * l_z_1 - l_z_0 * v90) - v88 * (l_y_1 * l_z_1 - l_z_0 * v98) + v95 * (l_y_1 * v90 - v89 * v98)) / v100;
        l_x_1 = v83 + l_x_0 * v84;
        l_y_0 = v85 + v92 * v86;
        v95 = l_x_1 + 0.5 * (l_y_0 - l_x_1);
        if (l_y_0 - l_x_1).Magnitude < 0.25 then
            return v95;
        else
            return (Vector3.new(0, 0, 0, 0));
        end;
    end;
end;
local function v129(v102) --[[ Line: 239 ]] --[[ Name: SmartCircleBehavior ]]
    -- upvalues: v10 (ref), v11 (ref), v7 (ref), v9 (ref), l_cos_0 (copy), l_sin_0 (copy), l_new_0 (copy), v8 (ref), v101 (copy)
    local l_unit_2 = v10.CFrame.upVector.unit;
    local l_unit_3 = v10.CFrame.rightVector.unit;
    v102[#v102 + 1] = v10.CFrame.p;
    v102[#v102 + 1] = v10.CFrame.p + l_unit_2;
    v102[#v102 + 1] = v10.CFrame.p - l_unit_2;
    v102[#v102 + 1] = v10.CFrame.p + l_unit_3;
    v102[#v102 + 1] = v10.CFrame.p - l_unit_3;
    if v11 then
        v102[#v102 + 1] = v11.CFrame.p;
    end;
    local v105 = v7.CFrame - v7.CFrame.p;
    local v106 = Vector3.new(0, 0.5, 0, 0) + (v10 and v10.Position or v9.Position);
    for v107 = 1, 24 do
        local v108 = 0.2617993877991494 * v107 - 1.5707963267948966;
        local v109 = v106 + v105 * (2.5 * l_new_0(l_cos_0(v108), l_sin_0(v108), 0));
        local v110 = v109 - v7.CFrame.p;
        local v111 = Ray.new(v106, v109 - v106);
        local l_PartOnRayWithIgnoreList_0, v113, v114 = game.Workspace:FindPartOnRayWithIgnoreList(v111, {
            v8
        }, false, false);
        local l_v109_0 = v109;
        if l_PartOnRayWithIgnoreList_0 then
            local v116 = v113 + 0.1 * v114.unit;
            local v117 = v116 - v106;
            local _ = v117.magnitude;
            local l_unit_4 = v117:Cross(v110).unit:Cross(v114).unit;
            local l_unit_5 = (v116 - v7.CFrame.p).unit;
            if v117.unit:Dot(-l_unit_4) < v117.unit:Dot(l_unit_5) then
                l_v109_0 = v101(v116, l_unit_4, v109, v110);
                if l_v109_0.Magnitude > 0 then
                    local v121 = Ray.new(v116, l_v109_0 - v116);
                    local l_PartOnRayWithIgnoreList_1, v123, v124 = game.Workspace:FindPartOnRayWithIgnoreList(v121, {
                        v8
                    }, false, false);
                    if l_PartOnRayWithIgnoreList_1 then
                        l_v109_0 = v123 + 0.1 * v124.unit;
                    end;
                else
                    l_v109_0 = v116;
                end;
            else
                l_v109_0 = v116;
            end;
            local v125 = Ray.new(v106, l_v109_0 - v106);
            local l_PartOnRayWithIgnoreList_2, v127, _ = game.Workspace:FindPartOnRayWithIgnoreList(v125, {
                v8
            }, false, false);
            if l_PartOnRayWithIgnoreList_2 then
                l_v109_0 = v127 - 0.1 * (l_v109_0 - v106).unit;
            end;
        end;
        v102[#v102 + 1] = l_v109_0;
    end;
end;
local function _() --[[ Line: 325 ]] --[[ Name: CheckTorsoReference ]]
    -- upvalues: v8 (ref), v10 (ref), v11 (ref)
    if v8 then
        v10 = v8:FindFirstChild("Torso");
        if not v10 then
            v10 = v8:FindFirstChild("UpperTorso");
            if not v10 then
                v10 = v8:FindFirstChild("HumanoidRootPart");
            end;
        end;
        v11 = v8:FindFirstChild("Head");
    end;
end;
local function v138(v131) --[[ Line: 339 ]] --[[ Name: OnCharacterAdded ]]
    -- upvalues: v14 (ref), v15 (ref), v8 (ref), v18 (ref), v3 (copy), v10 (ref), v11 (ref)
    if v14 then
        v14:disconnect();
        v14 = nil;
    end;
    if v15 then
        v15:disconnect();
        v15 = nil;
    end;
    v8 = v131;
    v18 = {};
    local function v133(v132) --[[ Line: 352 ]] --[[ Name: childAdded ]]
        -- upvalues: v3 (ref), v18 (ref), v10 (ref), v11 (ref)
        if v132:IsA("BasePart") then
            if v3[v132.Name] then
                v18[v132] = true;
            end;
            if v132.Name == "Torso" or v132.Name == "UpperTorso" then
                v10 = v132;
            end;
            if v132.Name == "Head" then
                v11 = v132;
            end;
        end;
    end;
    local function v135(v134) --[[ Line: 368 ]] --[[ Name: childRemoved ]]
        -- upvalues: v18 (ref), v8 (ref), v10 (ref), v11 (ref)
        v18[v134] = nil;
        if v8 then
            v10 = v8:FindFirstChild("Torso");
            if not v10 then
                v10 = v8:FindFirstChild("UpperTorso");
                if not v10 then
                    v10 = v8:FindFirstChild("HumanoidRootPart");
                end;
            end;
            v11 = v8:FindFirstChild("Head");
        end;
    end;
    v14 = v131.ChildAdded:connect(v133);
    v15 = v131.ChildRemoved:connect(v135);
    for _, v137 in pairs(v8:GetChildren()) do
        if v137:IsA("BasePart") then
            if v3[v137.Name] then
                v18[v137] = true;
            end;
            if v137.Name == "Torso" or v137.Name == "UpperTorso" then
                v10 = v137;
            end;
            if v137.Name == "Head" then
                v11 = v137;
            end;
        end;
    end;
end;
local function v140() --[[ Line: 383 ]] --[[ Name: OnCurrentCameraChanged ]]
    -- upvalues: v7 (ref)
    local l_CurrentCamera_0 = workspace.CurrentCamera;
    if l_CurrentCamera_0 then
        v7 = l_CurrentCamera_0;
    end;
end;
v0.Update = function(_) --[[ Line: 395 ]] --[[ Name: Update ]]
    -- upvalues: v8 (ref), v9 (ref), v10 (ref), v11 (ref), v13 (ref), v17 (copy), v7 (ref)
    if not v8 then
        return;
    else
        if not v9 then
            local l_Humanoid_0 = v8:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_0 and l_Humanoid_0.Torso then
                v9 = l_Humanoid_0.Torso;
            else
                v9 = v8:FindFirstChild("HumanoidRootPart");
                if not v9 then
                    return;
                end;
            end;
            local v143 = nil;
            do
                local l_v143_0 = v143;
                l_v143_0 = v9.AncestryChanged:connect(function(v145, v146) --[[ Line: 414 ]]
                    -- upvalues: v9 (ref), l_v143_0 (ref)
                    if v145 == v9 and not v146 then
                        v9 = nil;
                        if l_v143_0 and l_v143_0.Connected then
                            l_v143_0:Disconnect();
                            l_v143_0 = nil;
                        end;
                    end;
                end);
            end;
        end;
        if not v10 then
            if v8 then
                v10 = v8:FindFirstChild("Torso");
                if not v10 then
                    v10 = v8:FindFirstChild("UpperTorso");
                    if not v10 then
                        v10 = v8:FindFirstChild("HumanoidRootPart");
                    end;
                end;
                v11 = v8:FindFirstChild("Head");
            end;
            if not v10 then
                return;
            end;
        end;
        local v147 = {};
        v13(v147);
        local v148 = {};
        local v149 = {
            v8
        };
        local function _(v150) --[[ Line: 440 ]] --[[ Name: add ]]
            -- upvalues: v148 (copy), v17 (ref)
            v148[v150] = true;
            if not v17[v150] then
                v17[v150] = v150.LocalTransparencyModifier;
            end;
        end;
        local v152 = nil;
        local v153 = 0;
        local v154 = {};
        local _ = {};
        local v156 = 0.75;
        local v157 = 0.75;
        local v158 = v11 and v11.CFrame.p or v147[1];
        local v159 = v10 and v10.CFrame.p or v147[2];
        v152 = v7:GetPartsObscuringTarget({
            v158, 
            v159
        }, v149);
        for v160 = 1, #v152 do
            local v161 = v152[v160];
            v153 = v153 + 1;
            v154[v161] = true;
            for _, v163 in pairs(v161:GetChildren()) do
                if v163:IsA("Decal") or v163:IsA("Texture") then
                    v153 = v153 + 1;
                    break;
                end;
            end;
        end;
        if v153 > 0 then
            v156 = math.pow(0.375 / v153 + 0.375, 1 / v153);
            v157 = math.pow(0.25 / v153 + 0.25, 1 / v153);
        end;
        v152 = v7:GetPartsObscuringTarget(v147, v149);
        v158 = {};
        for v164 = 1, #v152 do
            local v165 = v152[v164];
            v158[v165] = v154[v165] and v156 or v157;
            if v165.Transparency < v158[v165] then
                v148[v165] = true;
                if not v17[v165] then
                    v17[v165] = v165.LocalTransparencyModifier;
                end;
            end;
            for _, v167 in pairs(v165:GetChildren()) do
                if (v167:IsA("Decal") or v167:IsA("Texture")) and v167.Transparency < v158[v165] then
                    v158[v167] = v158[v165];
                    v148[v167] = true;
                    if not v17[v167] then
                        v17[v167] = v167.LocalTransparencyModifier;
                    end;
                end;
            end;
        end;
        for v168, v169 in pairs(v17) do
            if v148[v168] then
                v168.LocalTransparencyModifier = v168.Transparency < 1 and (v158[v168] - v168.Transparency) / (1 - v168.Transparency) or 0;
            else
                v168.LocalTransparencyModifier = v169;
                v17[v168] = nil;
            end;
        end;
        return;
    end;
end;
v0.SetMode = function(_, v171) --[[ Line: 528 ]] --[[ Name: SetMode ]]
    -- upvalues: v30 (copy), v1 (copy), v12 (ref), v13 (ref), v16 (copy)
    v30(v171, "number");
    for _, v173 in pairs(v1) do
        if v173 == v171 then
            v12 = v171;
            v13 = v16[v12];
            return;
        end;
    end;
    error("Invalid mode number");
end;
v0.SetCustomBehavior = function(_, v175) --[[ Line: 540 ]] --[[ Name: SetCustomBehavior ]]
    -- upvalues: v30 (copy), v16 (copy), v1 (copy), v12 (ref), v13 (ref)
    v30(v175, "function");
    v16[v1.CUSTOM] = v175;
    if v12 == v1.CUSTOM then
        v13 = v175;
    end;
end;
v0.GetObscuredParts = function(_) --[[ Line: 548 ]] --[[ Name: GetObscuredParts ]]
    -- upvalues: v17 (copy)
    return v17;
end;
v0.Cleanup = function(_) --[[ Line: 553 ]] --[[ Name: Cleanup ]]
    -- upvalues: v17 (copy)
    for v178, v179 in pairs(v17) do
        v178.LocalTransparencyModifier = v179;
    end;
end;
workspace:GetPropertyChangedSignal("CurrentCamera"):connect(v140);
local l_CurrentCamera_1 = workspace.CurrentCamera;
if l_CurrentCamera_1 then
    v7 = l_CurrentCamera_1;
end;
l_LocalPlayer_0.CharacterAdded:connect(v138);
if l_LocalPlayer_0.Character then
    v138(l_LocalPlayer_0.Character);
end;
v16[v1.CUSTOM] = function() --[[ Line: 572 ]]

end;
v16[v1.LIMBS] = v34;
v16[v1.MOVEMENT] = v41;
v16[v1.CORNERS] = v48;
v16[v1.CIRCLE1] = v55;
v16[v1.CIRCLE2] = v55;
v16[v1.LIMBMOVE] = v59;
v16[v1.SMART_CIRCLE] = v129;
v16[v1.CHAR_OUTLINE] = v72;
v0:SetMode(l_SMART_CIRCLE_0);
return v0;
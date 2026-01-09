local v0 = {};
local _ = Vector3.new;
local _ = CFrame.new;
local _ = CFrame.Angles;
local _ = CFrame.fromAxisAngle;
local _ = Color3.new;
local _ = Region3.new;
local _ = Ray.new;
local l_new_5 = Vector2.new;
local l_new_6 = Vector3.new;
local _ = CFrame.new;
local _ = CFrame.Angles;
local l_new_8 = Color3.new;
local l_new_9 = UDim2.new;
local _ = math.ceil;
local _ = math.floor;
local l_random_0 = math.random;
local _ = math.max;
local _ = math.rad;
local _ = math.sin;
local _ = math.cos;
local _ = math.abs;
local v22 = nil;
local v23 = game:getService("Debris");
local l_v23_0 = v23 --[[ copy: 23 -> 37 ]];
v22 = function(v25, v26) --[[ Line: 17 ]]
    -- upvalues: l_v23_0 (copy)
    l_v23_0:AddItem(v25, v26);
end;
v23 = function(v27) --[[ Line: 20 ]] --[[ Name: count ]]
    local v28 = 0;
    for _, _ in pairs(v27) do
        v28 = v28 + 1;
    end;
    return v28;
end;
local function _(v31) --[[ Line: 27 ]] --[[ Name: rof ]]
    -- upvalues: l_random_0 (copy)
    return v31[l_random_0(1, #v31)];
end;
local function _(v33) --[[ Line: 28 ]] --[[ Name: rvec ]]
    -- upvalues: l_random_0 (copy), l_new_6 (copy)
    return (l_new_6(l_random_0(v33), 0, l_random_0(v33)));
end;
local _ = game:getService("ReplicatedStorage");
local v36 = game:getService("CollectionService");
local v37 = game:getService("TweenService");
local _ = game:getService("RunService");
local v39 = {
    l_new_8(1, 1, 1), 
    l_new_8(0, 1, 0), 
    l_new_8(1, 1, 0), 
    l_new_8(0, 1, 1), 
    l_new_8(1, 0, 1)
};
local v40 = {};
for _, v42 in ipairs(v39) do
    table.insert(v40, (v42:Lerp(l_new_8(0, 0, 0), 0.4)));
end;
local l_Frame_0 = Instance.new("Frame");
l_Frame_0.BackgroundTransparency = 1;
l_Frame_0.BorderSizePixel = 0;
l_Frame_0.ClipsDescendants = true;
l_Frame_0.AnchorPoint = l_new_5(0.5, 0.5);
v0.IsEnabled = function() --[[ Line: 69 ]] --[[ Name: IsEnabled ]]
    local v44 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v44 then
        return false;
    else
        local l_HideGlitchFX_0 = v44.Settings.HideGlitchFX;
        local v46 = true;
        if l_HideGlitchFX_0 ~= nil then
            v46 = not l_HideGlitchFX_0;
        end;
        return v46;
    end;
end;
v0.GlitchDigitalBeeOld = function(v47, _) --[[ Line: 82 ]] --[[ Name: GlitchDigitalBeeOld ]]
    -- upvalues: v0 (copy), v39 (copy), l_random_0 (copy)
    v0.AuraAroundPart(v47, 2);
    v0.GlitchImageGui(v47.FaceGui.Frame.ImageLabel);
    local v49 = Color3.fromRGB(127, 134, 136);
    local v50 = Color3.fromRGB(254, 240, 189);
    local v51 = Color3.fromRGB(213, 202, 156);
    local v52 = Color3.fromRGB(87, 122, 0);
    local v53 = Color3.fromRGB(61, 94, 39);
    v47.AntennaBall.Color = v53;
    spawn(function() --[[ Line: 99 ]]
        -- upvalues: v47 (copy), v39 (ref), l_random_0 (ref), v50 (copy), v49 (copy), v51 (copy), v52 (copy)
        local v54 = {
            "Bottom", 
            "Left", 
            "Right", 
            "Top"
        };
        local v55 = 0;
        for _ = 1, 5 do
            local l_ComputerFrame_0 = v47.ComputerFrame;
            local l_v39_0 = v39;
            l_ComputerFrame_0.Color = l_v39_0[l_random_0(1, #l_v39_0)];
            l_ComputerFrame_0 = v47;
            l_v39_0 = v39;
            l_ComputerFrame_0.Color = l_v39_0[l_random_0(1, #l_v39_0)];
            for _, v60 in ipairs(v54) do
                local v61 = v47[v60 .. "Texture"];
                local l_v39_1 = v39;
                v61.Color3 = l_v39_1[l_random_0(1, #l_v39_1)];
            end;
            l_ComputerFrame_0 = 0.025 + l_random_0() * 0.125;
            v55 = v55 + l_ComputerFrame_0;
            wait(l_ComputerFrame_0);
            if not v47.Parent then
                return;
            end;
        end;
        v47.ComputerFrame.Color = v50;
        v47.Color = v49;
        for _, v64 in ipairs(v54) do
            v47[v64 .. "Texture"].Color3 = v51;
        end;
        wait(1.25 - v55);
        if not v47.Parent then
            return;
        else
            v47.AntennaBall.Color = v52;
            return;
        end;
    end);
end;
v0.GlitchDigitalColors = function(v65, _) --[[ Line: 137 ]] --[[ Name: GlitchDigitalColors ]]
    -- upvalues: v39 (copy), l_random_0 (copy)
    local v67 = Color3.fromRGB(127, 134, 136);
    local v68 = Color3.fromRGB(254, 240, 189);
    local v69 = Color3.fromRGB(213, 202, 156);
    local v70 = Color3.fromRGB(87, 122, 0);
    local v71 = Color3.fromRGB(61, 94, 39);
    v65.AntennaBall.Color = v71;
    spawn(function() --[[ Line: 149 ]]
        -- upvalues: v65 (copy), v39 (ref), l_random_0 (ref), v68 (copy), v67 (copy), v69 (copy), v70 (copy)
        local v72 = {
            "Bottom", 
            "Left", 
            "Right", 
            "Top"
        };
        local v73 = 0;
        for _ = 1, 5 do
            local l_ComputerFrame_1 = v65.ComputerFrame;
            local l_v39_2 = v39;
            l_ComputerFrame_1.Color = l_v39_2[l_random_0(1, #l_v39_2)];
            l_ComputerFrame_1 = v65;
            l_v39_2 = v39;
            l_ComputerFrame_1.Color = l_v39_2[l_random_0(1, #l_v39_2)];
            for _, v78 in ipairs(v72) do
                local v79 = v65[v78 .. "Texture"];
                local l_v39_3 = v39;
                v79.Color3 = l_v39_3[l_random_0(1, #l_v39_3)];
            end;
            l_ComputerFrame_1 = 0.025 + l_random_0() * 0.125;
            v73 = v73 + l_ComputerFrame_1;
            wait(l_ComputerFrame_1);
            if not v65.Parent then
                return;
            end;
        end;
        v65.ComputerFrame.Color = v68;
        v65.Color = v67;
        for _, v82 in ipairs(v72) do
            v65[v82 .. "Texture"].Color3 = v69;
        end;
        wait(1.25 - v73);
        if not v65.Parent then
            return;
        else
            v65.AntennaBall.Color = v70;
            return;
        end;
    end);
end;
v0.GlitchPartColor = function(v83, v84) --[[ Line: 188 ]] --[[ Name: GlitchPartColor ]]
    -- upvalues: v39 (copy), l_random_0 (copy)
    if not v84 then
        v84 = v83.Color;
    end;
    spawn(function() --[[ Line: 192 ]]
        -- upvalues: v83 (copy), v39 (ref), l_random_0 (ref), v84 (ref)
        local v85 = 0;
        for _ = 1, 5 do
            local l_v83_0 = v83;
            local l_v39_4 = v39;
            l_v83_0.Color = l_v39_4[l_random_0(1, #l_v39_4)];
            l_v83_0 = 0.025 + l_random_0() * 0.125;
            v85 = v85 + l_v83_0;
            wait(l_v83_0);
            if not v83 then
                return;
            end;
        end;
        v83.Color = v84;
    end);
end;
v0.GlitchDigitalBeeFace = function(v89) --[[ Line: 213 ]] --[[ Name: GlitchDigitalBeeFace ]]
    -- upvalues: v0 (copy)
    v0.GlitchImageGui(v89.FaceGui.Frame.ImageLabel);
end;
v0.GlitchDigitalBee = function(v90, _) --[[ Line: 223 ]] --[[ Name: GlitchDigitalBee ]]
    -- upvalues: v0 (copy), v39 (copy), l_random_0 (copy)
    v0.AuraAroundPart(v90, 2);
    v0.GlitchImageGui(v90.FaceGui.Frame.ImageLabel);
    local v92 = Color3.fromRGB(127, 134, 136);
    local v93 = Color3.fromRGB(254, 240, 189);
    local v94 = Color3.fromRGB(213, 202, 156);
    local v95 = Color3.fromRGB(87, 122, 0);
    local v96 = Color3.fromRGB(61, 94, 39);
    v90.AntennaBall.Color = v96;
    spawn(function() --[[ Line: 240 ]]
        -- upvalues: v90 (copy), v39 (ref), l_random_0 (ref), v93 (copy), v92 (copy), v94 (copy), v95 (copy)
        local v97 = {
            "Bottom", 
            "Left", 
            "Right", 
            "Top"
        };
        local v98 = 0;
        for _ = 1, 5 do
            local l_ComputerFrame_2 = v90.ComputerFrame;
            local l_v39_5 = v39;
            l_ComputerFrame_2.Color = l_v39_5[l_random_0(1, #l_v39_5)];
            l_ComputerFrame_2 = v90;
            l_v39_5 = v39;
            l_ComputerFrame_2.Color = l_v39_5[l_random_0(1, #l_v39_5)];
            for _, v103 in ipairs(v97) do
                local v104 = v90[v103 .. "Texture"];
                local l_v39_6 = v39;
                v104.Color3 = l_v39_6[l_random_0(1, #l_v39_6)];
            end;
            l_ComputerFrame_2 = 0.025 + l_random_0() * 0.125;
            v98 = v98 + l_ComputerFrame_2;
            wait(l_ComputerFrame_2);
            if not v90.Parent then
                return;
            end;
        end;
        v90.ComputerFrame.Color = v93;
        v90.Color = v92;
        for _, v107 in ipairs(v97) do
            v90[v107 .. "Texture"].Color3 = v94;
        end;
        wait(1.25 - v98);
        if not v90.Parent then
            return;
        else
            v90.AntennaBall.Color = v95;
            return;
        end;
    end);
end;
v0.AuraAroundPos = function(v108, v109, v110) --[[ Line: 277 ]] --[[ Name: AuraAroundPos ]]
    -- upvalues: v0 (copy)
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Size = v109;
    l_Part_0.Position = v108;
    v0.AuraAroundPart(l_Part_0, 1, 2, nil, v110);
end;
v0.AuraAroundPart = function(v112, v113, v114, v115, v116) --[[ Line: 287 ]] --[[ Name: AuraAroundPart ]]
    -- upvalues: v0 (copy), l_random_0 (copy), v39 (copy), v40 (copy), v37 (copy), v22 (ref)
    if not v0.IsEnabled() then
        return;
    else
        if not v116 then
            v116 = 15;
        end;
        local l_Size_0 = v112.Size;
        local l_Position_0 = v112.Position;
        local l_X_0 = l_Size_0.X;
        local l_Y_0 = l_Size_0.Y;
        local l_Z_0 = l_Size_0.Z;
        if not v113 then
            v113 = 2;
        end;
        local v122 = v112:Clone();
        for _, v124 in ipairs(v122:GetChildren()) do
            if not v124:IsA("SpecialMesh") and not v124:IsA("CylinderMesh") then
                v124:Destroy();
            end;
        end;
        v122.Anchored = true;
        v122.CanCollide = false;
        v122.CastShadow = false;
        v122.Transparency = 0;
        local v125 = v122:Clone();
        v125.Name = "GlitchPart";
        v125.Anchored = true;
        v125.CanCollide = false;
        v125.Material = Enum.Material.Neon;
        v125.CastShadow = false;
        if not v114 then
            v114 = 1;
        end;
        v115 = if v115 then v115 + l_Position_0 else l_Position_0;
        local v126 = 1.66666 / v116;
        spawn(function() --[[ Line: 334 ]]
            -- upvalues: v116 (ref), l_random_0 (ref), l_X_0 (copy), v113 (ref), l_Y_0 (copy), v114 (ref), l_Z_0 (copy), v115 (ref), v125 (copy), v39 (ref), v40 (ref), v37 (ref), v22 (ref), v126 (copy)
            local v127 = 0;
            while v127 < v116 do
                local v128 = 2 + l_random_0(4);
                local v129 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
                for _ = 1, v128 do
                    local v131 = Vector3.new((l_random_0() - 0.5) * l_X_0 * 2 * 0.4 * v113, (l_random_0() - 0.5) * l_Y_0 * 2 * 0.4 * v113 * v114, (l_random_0() - 0.5) * l_Z_0 * 2 * 0.4 * v113) + v115;
                    local v132 = Vector3.new(l_X_0 * 0.1 + l_random_0() * l_X_0 * 0.4 * v113, l_Y_0 * 0.025 + l_random_0() * l_Y_0 * 0.1 * v113 * v114, l_Z_0 * 0.1 + l_random_0() * l_Z_0 * 0.4 * v113);
                    local v133 = v131 + Vector3.new(l_X_0 * (l_random_0() - 0.5) * 0.15 * v113, l_Y_0 * (l_random_0() - 0.5) * 0.05 * v113 * v114, l_Z_0 * (l_random_0() - 0.5) * 0.15 * v113);
                    local l_v131_0 = v131;
                    if l_random_0() < 0.5 then
                        local l_l_v131_0_0 = l_v131_0;
                        l_v131_0 = v133;
                        v133 = l_l_v131_0_0;
                    end;
                    local v136 = (l_random_0() + l_random_0()) * 0.5;
                    local v137 = v125:clone();
                    v137.Position = v133;
                    v137.Size = v132;
                    v137.Parent = workspace.Particles;
                    if l_random_0() < 0.5 then
                        v137.Material = Enum.Material.ForceField;
                        local l_v39_7 = v39;
                        v137.Color = l_v39_7[l_random_0(1, #l_v39_7)];
                    else
                        v137.Transparency = 0.8 - math.random() * 0.8;
                        local l_v40_0 = v40;
                        v137.Color = l_v40_0[l_random_0(1, #l_v40_0)];
                    end;
                    v37:Create(v137, v129, {
                        Position = l_v131_0
                    }):Play();
                    v22(v137, v136);
                end;
                v127 = v127 + v128;
                wait(v126);
            end;
        end);
        v122:Destroy();
        v125:Destroy();
        return;
    end;
end;
v0.AuraAroundZonePart = function(v140, v141, v142, v143, v144) --[[ Line: 408 ]] --[[ Name: AuraAroundZonePart ]]
    -- upvalues: v0 (copy), l_random_0 (copy), v39 (copy), v40 (copy), v37 (copy), v22 (ref)
    if not v0.IsEnabled() then
        return;
    else
        local l_Size_1 = v140.Size;
        local l_Position_1 = v140.Position;
        local l_X_1 = l_Size_1.X;
        local l_Y_1 = l_Size_1.Y;
        local l_Z_1 = l_Size_1.Z;
        local v150 = v140:Clone();
        v150.Anchored = true;
        v150.CanCollide = false;
        v150.CastShadow = false;
        v150.Transparency = 0;
        local v151 = v150:Clone();
        v151.Name = "GlitchPart";
        v151.Anchored = true;
        v151.CanCollide = false;
        v151.Material = Enum.Material.Neon;
        v151.CastShadow = false;
        v143 = if v143 then v143 + l_Position_1 else l_Position_1;
        local v152 = 1.66666 / v144;
        local v153 = v141 * 0.5;
        spawn(function() --[[ Line: 442 ]]
            -- upvalues: v144 (copy), l_random_0 (ref), l_X_1 (copy), v141 (copy), l_Y_1 (copy), l_Z_1 (copy), v143 (ref), v153 (copy), v142 (copy), v151 (copy), v39 (ref), v40 (ref), v37 (ref), v22 (ref), v152 (copy)
            local v154 = 0;
            while v154 < v144 do
                local v155 = 2 + l_random_0(4);
                local v156 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
                for _ = 1, v155 do
                    local v158 = Vector3.new((l_random_0() - 0.5) * l_X_1 * 2 * 0.4 * v141, (l_random_0() - 0.5) * l_Y_1 * 2 * 0.4 * v141, (l_random_0() - 0.5) * l_Z_1 * 2 * 0.4 * v141) + v143;
                    local v159 = Vector3.new(l_X_1 * 0.1 + l_random_0() * l_X_1 * 0.4 * v153, l_Y_1 * 0.025 + l_random_0() * l_Y_1 * 0.1 * v153 * v142, l_Z_1 * 0.1 + l_random_0() * l_Z_1 * 0.4 * v153);
                    local v160 = v158 + Vector3.new(l_X_1 * (l_random_0() - 0.5) * 0.15 * v141, l_Y_1 * (l_random_0() - 0.5) * 0.05 * v141, l_Z_1 * (l_random_0() - 0.5) * 0.15 * v141);
                    local l_v158_0 = v158;
                    if l_random_0() < 0.5 then
                        local l_l_v158_0_0 = l_v158_0;
                        l_v158_0 = v160;
                        v160 = l_l_v158_0_0;
                    end;
                    local v163 = (l_random_0() + l_random_0()) * 0.5;
                    local v164 = v151:clone();
                    v164.Position = v160;
                    v164.Size = v159;
                    v164.Parent = workspace.Particles;
                    if l_random_0() < 0.5 then
                        v164.Material = Enum.Material.ForceField;
                        local l_v39_8 = v39;
                        v164.Color = l_v39_8[l_random_0(1, #l_v39_8)];
                    else
                        v164.Transparency = 0.8 - math.random() * 0.3;
                        local l_v40_1 = v40;
                        v164.Color = l_v40_1[l_random_0(1, #l_v40_1)];
                    end;
                    v37:Create(v164, v156, {
                        Position = l_v158_0
                    }):Play();
                    v22(v164, v163);
                end;
                v154 = v154 + v155;
                wait(v152);
            end;
        end);
        v150:Destroy();
        v151:Destroy();
        return;
    end;
end;
v0.AuraAroundToken = function(v167, v168, v169, v170) --[[ Line: 511 ]] --[[ Name: AuraAroundToken ]]
    -- upvalues: v0 (copy), l_random_0 (copy), v39 (copy), v40 (copy), v37 (copy), v22 (ref)
    if not v0.IsEnabled() then
        return;
    else
        local l_Size_2 = v167.Size;
        local l_Position_2 = v167.Position;
        local l_X_2 = l_Size_2.X;
        local l_Y_2 = l_Size_2.Y;
        local l_Z_2 = l_Size_2.Z;
        local v176 = v167:Clone();
        v176.Anchored = true;
        v176.CanCollide = false;
        v176.CastShadow = false;
        v176.Transparency = 0;
        local v177 = v176:Clone();
        v177.Name = "GlitchPart";
        v177.Anchored = true;
        v177.CanCollide = false;
        v177.Material = Enum.Material.Neon;
        v177.CastShadow = false;
        v169 = if v169 then v169 + l_Position_2 else l_Position_2;
        local v178 = 1.66666 / v170;
        spawn(function() --[[ Line: 544 ]]
            -- upvalues: v170 (copy), l_random_0 (ref), l_X_2 (copy), v168 (copy), l_Y_2 (copy), l_Z_2 (copy), v169 (ref), v177 (copy), v39 (ref), v40 (ref), v37 (ref), v22 (ref), v178 (copy)
            local v179 = 0;
            while v179 < v170 do
                local v180 = 2 + l_random_0(4);
                local v181 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
                for _ = 1, v180 do
                    local v183 = Vector3.new((l_random_0() - 0.5) * l_X_2 * 2 * 0.4 * v168 * 2, (l_random_0() - 0.5) * l_Y_2 * 2 * 0.4 * v168 * 2, (l_random_0() - 0.5) * l_Z_2 * 2 * 0.4 * v168 * 2) + v169;
                    local v184 = Vector3.new(l_X_2 * 0.1 + l_random_0() * l_X_2, l_Y_2 * 0.1 + l_random_0() * l_Y_2, l_Z_2 * 0.1 + l_random_0() * l_Z_2);
                    local v185 = v183 + Vector3.new(l_X_2 * (l_random_0() - 0.5) * 0.15 * v168 * 2, l_Y_2 * (l_random_0() - 0.5) * 0.05 * v168 * 2, l_Z_2 * (l_random_0() - 0.5) * 0.15 * v168 * 2);
                    local l_v183_0 = v183;
                    if l_random_0() < 0.5 then
                        local l_l_v183_0_0 = l_v183_0;
                        l_v183_0 = v185;
                        v185 = l_l_v183_0_0;
                    end;
                    local v188 = (l_random_0() + l_random_0()) * 0.5;
                    local v189 = v177:clone();
                    v189.Position = v185;
                    v189.Size = v184;
                    v189.Parent = workspace.Particles;
                    if l_random_0() < 0.5 then
                        v189.Material = Enum.Material.ForceField;
                        local l_v39_9 = v39;
                        v189.Color = l_v39_9[l_random_0(1, #l_v39_9)];
                    else
                        v189.Transparency = 0.8 - math.random() * 0.3;
                        local l_v40_2 = v40;
                        v189.Color = l_v40_2[l_random_0(1, #l_v40_2)];
                    end;
                    v37:Create(v189, v181, {
                        Position = l_v183_0
                    }):Play();
                    v22(v189, v188);
                end;
                v179 = v179 + v180;
                wait(v178);
            end;
        end);
        v176:Destroy();
        v177:Destroy();
        return;
    end;
end;
v0.GlitchImageGui = function(v192) --[[ Line: 611 ]] --[[ Name: GlitchImageGui ]]
    -- upvalues: v0 (copy), l_new_9 (copy), v36 (copy), l_new_5 (copy), l_random_0 (copy), l_Frame_0 (copy), v39 (copy), v37 (copy), v22 (ref)
    if not v0.IsEnabled() then
        return;
    else
        local _ = {};
        local l_AbsoluteSize_0 = v192.AbsoluteSize;
        local l_AbsolutePosition_0 = v192.AbsolutePosition;
        local l_X_3 = l_AbsoluteSize_0.X;
        local l_Y_3 = l_AbsoluteSize_0.Y;
        local v198 = l_new_9(0, l_X_3, 0, l_Y_3);
        local _ = l_new_9(0, l_AbsolutePosition_0.X, 0, l_AbsolutePosition_0.Y);
        local v200 = v192:clone();
        v36:RemoveTag(v200, "GlitchEffect");
        v200.Size = v198;
        v200.AnchorPoint = l_new_5();
        local _ = v192.ImageTransparency;
        v192.ImageTransparency = 1;
        spawn(function() --[[ Line: 631 ]]
            -- upvalues: l_random_0 (ref), l_new_9 (ref), l_X_3 (copy), l_Y_3 (copy), l_Frame_0 (ref), v39 (ref), v192 (copy), v37 (ref), v200 (copy), v22 (ref)
            local v202 = 0;
            while v202 < 12 do
                local v203 = 3 + l_random_0(6);
                local v204 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
                for _ = 1, v203 do
                    local v206 = l_new_9(0, (l_random_0() - 0.5) * l_X_3 * 2, 0, l_random_0() * l_Y_3);
                    local v207 = l_new_9(0, l_random_0() * l_X_3 * 0.5, 0, l_random_0() * l_Y_3 * 0.1);
                    local v208 = v206 + l_new_9((l_random_0() - 0.5) * 0.15, 0, (l_random_0() - 0.5) * 0.05, 0);
                    local l_v206_0 = v206;
                    if l_random_0() < 0.5 then
                        local l_l_v206_0_0 = l_v206_0;
                        l_v206_0 = v208;
                        v208 = l_l_v206_0_0;
                    end;
                    local v211 = (l_random_0() + l_random_0()) * 0.5;
                    local v212 = l_Frame_0:clone();
                    local l_v39_10 = v39;
                    v212.BackgroundColor3 = l_v39_10[l_random_0(1, #l_v39_10)];
                    v212.Position = v208;
                    v212.Size = v207 + v207;
                    v212.Parent = v192;
                    v37:Create(v212, v204, {
                        Position = l_v206_0
                    }):Play();
                    local v214 = v200:clone();
                    v214.Position = v207 - v206;
                    local l_v39_11 = v39;
                    v214.ImageColor3 = l_v39_11[l_random_0(1, #l_v39_11)];
                    v214.Parent = v212;
                    v22(v212, v211);
                end;
                v202 = v202 + v203;
                wait(0.03333333333333333);
            end;
        end);
        local v216 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0);
        v37:Create(v192, v216, {
            ImageTransparency = 0
        }):Play();
        return;
    end;
end;
v0.GlitchDigitalShopGui = function(v217) --[[ Line: 675 ]] --[[ Name: GlitchDigitalShopGui ]]
    -- upvalues: v0 (copy), l_new_9 (copy), v36 (copy), l_new_5 (copy), l_random_0 (copy), l_Frame_0 (copy), v39 (copy), v37 (copy), v22 (ref)
    if not v0.IsEnabled() then
        return;
    else
        local _ = {};
        local l_AbsoluteSize_1 = v217.AbsoluteSize;
        local l_AbsolutePosition_1 = v217.AbsolutePosition;
        local l_X_4 = l_AbsoluteSize_1.X;
        local l_Y_4 = l_AbsoluteSize_1.Y;
        local v223 = l_new_9(0, l_X_4, 0, l_Y_4);
        local _ = l_new_9(0, l_AbsolutePosition_1.X, 0, l_AbsolutePosition_1.Y);
        local v225 = v217:clone();
        v36:RemoveTag(v225, "GlitchEffect");
        v225.Size = v223;
        v225.AnchorPoint = l_new_5();
        local _ = v217.ImageTransparency;
        v217.ImageTransparency = 1;
        spawn(function() --[[ Line: 695 ]]
            -- upvalues: l_random_0 (ref), l_new_9 (ref), l_X_4 (copy), l_Y_4 (copy), l_Frame_0 (ref), v39 (ref), v217 (copy), v37 (ref), v225 (copy), v22 (ref)
            local v227 = 0;
            while v227 < 8 do
                local v228 = 3 + l_random_0(6);
                local v229 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
                for _ = 1, v228 do
                    local v231 = l_new_9(0, (l_random_0() - 0.5) * l_X_4 * 2, 0, l_random_0() * l_Y_4);
                    local v232 = l_new_9(0, l_random_0() * l_X_4 * 0.5, 0, l_random_0() * l_Y_4 * 0.1);
                    local v233 = v231 + l_new_9((l_random_0() - 0.5) * 0.15, 0, (l_random_0() - 0.5) * 0.05, 0);
                    local l_v231_0 = v231;
                    if l_random_0() < 0.5 then
                        local l_l_v231_0_0 = l_v231_0;
                        l_v231_0 = v233;
                        v233 = l_l_v231_0_0;
                    end;
                    local v236 = (l_random_0() + l_random_0()) * 0.5;
                    local v237 = l_Frame_0:clone();
                    local l_v39_12 = v39;
                    v237.BackgroundColor3 = l_v39_12[l_random_0(1, #l_v39_12)];
                    v237.Position = v233;
                    v237.Size = v232 + v232;
                    v237.Parent = v217;
                    v37:Create(v237, v229, {
                        Position = l_v231_0
                    }):Play();
                    local v239 = v225:clone();
                    v239.Position = v232 - v231;
                    local l_v39_13 = v39;
                    v239.ImageColor3 = l_v39_13[l_random_0(1, #l_v39_13)];
                    v239.Parent = v237;
                    v22(v237, v236);
                end;
                v227 = v227 + v228;
                wait(0.03333333333333333);
            end;
        end);
        local v241 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0);
        v37:Create(v217, v241, {
            ImageTransparency = 0
        }):Play();
        return;
    end;
end;
v0.RunForPartWithFade = function(v242, v243) --[[ Line: 736 ]] --[[ Name: RunForPartWithFade ]]
    -- upvalues: v37 (copy), v22 (ref), l_random_0 (copy), v39 (copy)
    local l_Size_3 = v242.Size;
    local l_Position_3 = v242.Position;
    local l_X_5 = l_Size_3.X;
    local l_Y_5 = l_Size_3.Y;
    local l_Z_3 = l_Size_3.Z;
    v242.Transparency = 1;
    local v249 = v242:Clone();
    for _, v251 in ipairs(v249:GetChildren()) do
        v251:Destroy();
    end;
    v249.Anchored = true;
    v249.CanCollide = false;
    v249.CastShadow = false;
    v249.Parent = workspace;
    v249.Transparency = 0;
    local v252 = v249:Clone();
    v252.Name = "GlitchPart";
    v252.Anchored = true;
    v252.CanCollide = false;
    v252.Material = Enum.Material.Neon;
    v252.CastShadow = false;
    local v253 = TweenInfo.new(0.2, Enum.EasingStyle.Quint, 0, 0, false);
    local v254 = v37:Create(v249, v253, {
        Transparency = 1
    });
    if v243 then
        v254.Completed:Connect(function() --[[ Line: 787 ]]
            -- upvalues: v37 (ref), v249 (copy), v253 (copy)
            wait(0.6);
            v37:Create(v249, v253, {
                Transparency = 0
            }):Play();
        end);
    end;
    v254:Play();
    v22(v249, 2);
    local v255 = 0;
    while v255 < 10 do
        local v256 = l_random_0(3);
        local v257 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
        for _ = 1, v256 do
            local v259 = Vector3.new((l_random_0() - 0.5) * l_X_5 * 2 * 0.4, (l_random_0() - 0.5) * l_X_5 * 2 * 0.4, (l_random_0() - 0.5) * l_Z_3 * 2 * 0.4) + l_Position_3;
            local v260 = Vector3.new(l_X_5 * 0.1 + l_random_0() * l_X_5 * 0.4, l_Y_5 * 0.05 + l_random_0() * l_Y_5 * 0.2, l_Z_3 * 0.1 + l_random_0() * l_Z_3 * 0.4);
            local v261 = v259 + Vector3.new(l_X_5 * (l_random_0() - 0.5) * 0.15, l_Y_5 * (l_random_0() - 0.5) * 0.05, l_Z_3 * (l_random_0() - 0.5) * 0.15);
            local l_v259_0 = v259;
            if l_random_0() < 0.5 then
                local l_l_v259_0_0 = l_v259_0;
                l_v259_0 = v261;
                v261 = l_l_v259_0_0;
            end;
            local v264 = (l_random_0() + l_random_0()) * 0.5;
            local v265 = v252:clone();
            v265.Position = v261;
            v265.Size = v260;
            local l_v39_14 = v39;
            v265.Color = l_v39_14[l_random_0(1, #l_v39_14)];
            v265.Parent = v249;
            v37:Create(v265, v257, {
                Position = l_v259_0
            }):Play();
            v22(v265, v264);
        end;
        v255 = v255 + v256;
        wait(0.03333333333333333);
    end;
end;
v0.RunForPartOld = function(v267) --[[ Line: 871 ]] --[[ Name: RunForPartOld ]]
    -- upvalues: l_random_0 (copy), v39 (copy), v37 (copy), v22 (ref)
    local l_Size_4 = v267.Size;
    local l_Position_4 = v267.Position;
    local l_X_6 = l_Size_4.X;
    local l_Y_6 = l_Size_4.Y;
    local l_Z_4 = l_Size_4.Z;
    local v273 = v267:Clone();
    v273.Name = "GlitchPart";
    v273.Anchored = true;
    v273.CanCollide = false;
    v273.Material = Enum.Material.Neon;
    v273.CastShadow = false;
    v267.Transparency = 0.5;
    local v274 = 0;
    while v274 < 30 do
        local v275 = l_random_0(7);
        local v276 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
        for _ = 1, v275 do
            local v278 = Vector3.new((l_random_0() - 0.5) * l_X_6 * 2 * 0.2, (l_random_0() - 0.5) * l_X_6 * 2 * 0.2, (l_random_0() - 0.5) * l_Z_4 * 2 * 0.2) + l_Position_4;
            local v279 = Vector3.new(l_X_6 * 0.1 + l_random_0() * l_X_6 * 0.4, l_Y_6 * 0.05 + l_random_0() * l_Y_6 * 0.2, l_Z_4 * 0.1 + l_random_0() * l_Z_4 * 0.4);
            local v280 = v278 + Vector3.new(l_X_6 * (l_random_0() - 0.5) * 0.15, l_Y_6 * (l_random_0() - 0.5) * 0.05, l_Z_4 * (l_random_0() - 0.5) * 0.15);
            local l_v278_0 = v278;
            if l_random_0() < 0.5 then
                local l_l_v278_0_0 = l_v278_0;
                l_v278_0 = v280;
                v280 = l_l_v278_0_0;
            end;
            local v283 = (l_random_0() + l_random_0()) * 0.5;
            local v284 = v273:clone();
            v284.Position = v280;
            v284.Size = v279;
            local l_v39_15 = v39;
            v284.Color = l_v39_15[l_random_0(1, #l_v39_15)];
            v284.Parent = v267;
            v37:Create(v284, v276, {
                Position = l_v278_0
            }):Play();
            v22(v284, v283);
        end;
        v274 = v274 + v275;
        wait();
    end;
    v267.Transparency = 1;
    wait(0.5);
    v267.Transparency = 0;
end;
return v0;
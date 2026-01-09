local v0 = {};
local l_Debris_0 = game:GetService("Debris");
local v2 = require(game.ReplicatedStorage.WeldBetween);
local v3 = require(game.ReplicatedStorage.Utils.MoneyLib);
local l_Part_0 = Instance.new("Part");
l_Part_0.BrickColor = BrickColor.new("Bright red");
l_Part_0.FormFactor = "Custom";
l_Part_0.Material = "Neon";
l_Part_0.Transparency = 0.35;
l_Part_0.Anchored = true;
l_Part_0.CanCollide = false;
local l_HoneyBeam_0 = game.ReplicatedStorage.Particles.HoneyBeam;
local l_HoneyBeamShiny_0 = game.ReplicatedStorage.Particles.HoneyBeamShiny;
local l_TextRoot_0 = game.Workspace:WaitForChild("TextRoot");
local v8 = l_TextRoot_0:WaitForChild("TextBubble"):Clone();
local l_TextLabel_0 = v8.TextLabel;
local l_Particles_0 = game.Workspace:WaitForChild("Particles");
local v11 = {};
local v12 = {};
v12.Crit = {
    Color = Color3.fromRGB(40, 255, 9), 
    EntryFormat = function(v13) --[[ Line: 64 ]] --[[ Name: EntryFormat ]]
        return v13.TextColor3;
    end, 
    Update = function(v14) --[[ Line: 71 ]] --[[ Name: Update ]]
        -- upvalues: v12 (copy)
        local v15 = tick();
        local v16 = math.sin(v15 * 25) * 15;
        local v17 = math.sin(v15 * 40) * 0.5;
        for v18, v19 in pairs(v14) do
            v18.TextColor3 = v19:lerp(v12.Crit.Color, v17);
            v18.Rotation = v16;
        end;
    end
};
v12.Shimmer = {
    Color = Color3.fromRGB(253, 242, 208), 
    EntryFormat = function(v20) --[[ Line: 95 ]] --[[ Name: EntryFormat ]]
        return {
            Color = v20.TextColor3, 
            Start = tick()
        };
    end, 
    Update = function(v21) --[[ Line: 106 ]] --[[ Name: Update ]]
        -- upvalues: v12 (copy)
        for v22, v23 in pairs(v21) do
            local v24 = math.sin((tick() - v23.Start) * 9);
            v22.TextColor3 = v23.Color:lerp(v12.Shimmer.Color, v24);
        end;
    end
};
v12.SuperCrit = {
    Color = Color3.fromRGB(181, 61, 255), 
    StrokeColor = Color3.fromRGB(150, 75, 255), 
    EntryFormat = function(v25, v26, v27, v28, v29) --[[ Line: 128 ]] --[[ Name: EntryFormat ]]
        -- upvalues: v12 (copy), v0 (copy), v11 (copy)
        local v30 = {
            C = v25.TextColor3
        };
        local l_Position_0 = v25.Position;
        local l_Size_0 = v25.Size;
        v25.Text = v25.Text .. "!";
        v25.Position = UDim2.new(l_Position_0.X.Scale - 1.75, l_Position_0.X.Offset, l_Position_0.Y.Scale - 2.25, l_Position_0.Y.Offset);
        v25.Size = UDim2.new(l_Size_0.X.Scale * 2, l_Size_0.X.Offset * 2, l_Size_0.Y.Scale * 2, l_Size_0.Y.Offset * 2);
        local v33 = UDim2.new(l_Position_0.X.Scale, l_Position_0.X.Offset, l_Position_0.Y.Scale - 1, l_Position_0.Y.Offset);
        v25.TextColor3 = v12.SuperCrit.Color;
        v25.TextStrokeColor3 = v12.SuperCrit.StrokeColor;
        v25:TweenSizeAndPosition(l_Size_0, l_Position_0, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() --[[ Line: 167 ]]
            -- upvalues: v26 (copy), v30 (copy), v25 (copy), v12 (ref), v33 (copy), v29 (copy), v0 (ref), v27 (copy), v28 (copy), v11 (ref)
            wait(v26 - 0.35);
            v30.Fade = tick();
            v25.TextColor3 = v12.SuperCrit.Color;
            local v34 = UDim2.new(0.25 * v25.Size.X.Scale, 0, 0.25 * v25.Size.Y.Scale, 0);
            v25:TweenSizeAndPosition(v34, v33, "In", "Linear", 0.1, true, function() --[[ Line: 180 ]]
                -- upvalues: v29 (ref), v0 (ref), v27 (ref), v28 (ref), v11 (ref), v25 (ref)
                if v29 then
                    for _, v36 in ipairs(v29) do
                        v0.RemoveTextEffect(v27.TextLabel, v36);
                    end;
                end;
                if v28 then
                    v28(v27);
                end;
                v11[v25] = nil;
                v27:Destroy();
            end);
        end);
        v11[v25] = true;
        return v30;
    end, 
    HoneyColor = Color3.fromRGB(255, 186, 75), 
    HoneyBorderColor = Color3.fromRGB(188, 114, 48), 
    Update = function(v37) --[[ Line: 203 ]] --[[ Name: Update ]]
        -- upvalues: v12 (copy)
        local v38 = tick();
        local v39 = math.sin(v38 * 15) * 20;
        local v40 = math.sin(v38 * 6);
        v40 = 1 - v40 * v40;
        local v41 = 1 - math.pow(math.sin(v38 * 10), 1.25);
        local v42 = v12.SuperCrit.StrokeColor:Lerp(Color3.fromRGB(84, 42, 152), v41);
        for v43, v44 in pairs(v37) do
            if not v44.Fade then
                v43.TextColor3 = v44.C:lerp(v12.SuperCrit.Color, v40);
            end;
            v43.TextStrokeColor3 = v42;
            v43.Rotation = v39;
        end;
    end
};
local v45 = {};
for v46, _ in pairs(v12) do
    v45[v46] = {};
end;
v0.ApplyTextEffect = function(v48, v49, v50, v51, v52, v53) --[[ Line: 266 ]] --[[ Name: ApplyTextEffect ]]
    -- upvalues: v45 (copy), v12 (copy)
    v45[v49][v48] = v12[v49].EntryFormat(v48, v50, v51, v52, v53);
end;
v0.RemoveTextEffect = function(v54, v55) --[[ Line: 274 ]] --[[ Name: RemoveTextEffect ]]
    -- upvalues: v45 (copy)
    v45[v55][v54] = nil;
end;
v0.UpdateTextEffects = function() --[[ Line: 281 ]] --[[ Name: UpdateTextEffects ]]
    -- upvalues: v12 (copy), v45 (copy)
    for v56, v57 in pairs(v12) do
        local v58 = v45[v56];
        v57.Update(v58);
    end;
end;
v0.Update = function() --[[ Line: 305 ]] --[[ Name: Update ]]
    -- upvalues: v0 (copy)
    v0.UpdateTextEffects();
end;
v0.MakeBeam = function(_, v60, v61, v62, v63, v64, v65) --[[ Line: 317 ]] --[[ Name: MakeBeam ]]
    -- upvalues: l_Part_0 (copy), l_Particles_0 (copy), l_Debris_0 (copy)
    local v66 = l_Part_0:Clone();
    v66.Parent = l_Particles_0;
    if v62 then
        v66.Color = v62;
    end;
    if not v65 then
        v65 = 0.3;
    end;
    local l_magnitude_0 = (v60 - v61).magnitude;
    v66.Size = Vector3.new(v65, v65, l_magnitude_0);
    v66.CFrame = CFrame.new(v60, v61) * CFrame.new(0, 0, -l_magnitude_0 / 2);
    if v64 then
        v66.Material = v64;
    end;
    if not v63 then
        v63 = 0.1;
    end;
    l_Debris_0:AddItem(v66, v63);
    return v66;
end;
local v68 = -1;
local v69 = 0;
v0.MakeSmokePuff = function(_, v71, v72) --[[ Line: 352 ]] --[[ Name: MakeSmokePuff ]]
    -- upvalues: v2 (copy), l_Particles_0 (copy), v68 (ref), v69 (ref)
    local v73 = script["Smoke Puff"]:Clone();
    v73.Position = v71;
    local v74 = false;
    if v72 then
        v74 = v72.Silent;
        if v72.Scale then
            local v75 = {};
            local l_Keypoints_0 = v73.Smoke.Size.Keypoints;
            for v77, v78 in ipairs(l_Keypoints_0) do
                v75[v77] = NumberSequenceKeypoint.new(v78.Time, v78.Value * v72.Scale, v78.Envelope * v72.Scale);
            end;
            v73.Smoke.Size = NumberSequence.new(v75);
        end;
        if v72.Lifetime then
            v73.Lifetime.Value = v72.Lifetime;
        end;
        if v72.Rate then
            v73.Smoke.Rate = v72.Rate;
        end;
        if v72.Part then
            v73.Anchored = false;
            v2(v73, v72.Part);
        end;
        if v72.LockedToPart then
            v73.Smoke.LockedToPart = v72.LockedToPart;
        end;
    end;
    v73.Parent = l_Particles_0;
    if not v74 then
        local v79 = math.floor(tick() * 10);
        if v68 < v79 then
            v68 = v79;
            v69 = 1;
        else
            v69 = v69 + 1;
        end;
        v73.Sound.Volume = 2 / v69;
        v73.Sound.PlaybackSpeed = 0.5 + math.random() * 0.1;
        v73.Sound:Play();
    end;
    return v73;
end;
v0.MakeExplosion = function(_, v81, v82) --[[ Line: 445 ]] --[[ Name: MakeExplosion ]]
    -- upvalues: l_Particles_0 (copy)
    local l_Explosion_0 = Instance.new("Explosion");
    if not v82 then
        v82 = 12;
    end;
    l_Explosion_0.BlastRadius = v82;
    l_Explosion_0.ExplosionType = Enum.ExplosionType.NoCraters;
    l_Explosion_0.BlastPressure = 0;
    l_Explosion_0.Position = v81;
    l_Explosion_0.Parent = l_Particles_0;
end;
v0.MakeHoneyStream = function(_, v85, v86, v87) --[[ Line: 461 ]] --[[ Name: MakeHoneyStream ]]
    -- upvalues: l_HoneyBeamShiny_0 (copy), l_HoneyBeam_0 (copy)
    local v88 = nil;
    if v87 then
        v88 = l_HoneyBeamShiny_0:Clone();
        v88.Name = "HoneyBeam";
    else
        v88 = l_HoneyBeam_0:Clone();
    end;
    v88.Parent = v85;
    v88.Attachment0 = v85;
    v88.Attachment1 = v86;
    return v88;
end;
v0.MakeShockwave = function(_, v90, v91, v92, v93, v94, v95, v96) --[[ Line: 479 ]] --[[ Name: MakeShockwave ]]
    -- upvalues: l_Particles_0 (copy)
    if not v94 then
        v94 = script.Shockwave;
    end;
    if not v93 then
        v93 = 4;
    end;
    local v97 = v94:Clone();
    if not v95 then
        v95 = Vector3.new(0.01, v92, 0.01);
    end;
    if not v96 then
        v96 = Vector3.new(v91, v92 * 0.3, v91);
    end;
    v97.Size = v95;
    v97.Position = v90;
    v97.Parent = l_Particles_0;
    local v98 = TweenInfo.new(v93, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    game:GetService("TweenService"):Create(v97, v98, {
        Size = v96, 
        Transparency = 1
    }):Play();
    game:GetService("Debris"):AddItem(v97, v93);
    return v97;
end;
v0.MakeGust = function(_, v100, v101, v102) --[[ Line: 515 ]] --[[ Name: MakeGust ]]
    -- upvalues: l_Particles_0 (copy)
    local v103 = script.Gust:Clone();
    v103.CFrame = CFrame.new(v100, v101);
    v103.Parent = l_Particles_0;
    require(game.ServerStorage.SoundTools).Play(script.GustSound:Clone(), v100, 4);
    game:GetService("TweenService"):Create(v103, TweenInfo.new(v102, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = v101
    }):Play();
    game:GetService("Debris"):AddItem(v103, v102 + 2);
end;
v0.MakeOilGlob = function(_, v105, v106, v107) --[[ Line: 543 ]] --[[ Name: MakeOilGlob ]]
    -- upvalues: l_Particles_0 (copy), l_Debris_0 (copy)
    local v108 = script.OilGlob:Clone();
    v108.CFrame = CFrame.new(v105, v106);
    v108.Parent = l_Particles_0;
    game:GetService("TweenService"):Create(v108, TweenInfo.new(v107, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = v106
    }):Play();
    l_Debris_0:AddItem(v108, v107 + 1);
end;
v0.MakeGlichTrail = function(_, v110, v111, v112, v113) --[[ Line: 568 ]] --[[ Name: MakeGlichTrail ]]
    -- upvalues: l_Debris_0 (copy)
    local v114 = require(game.ReplicatedStorage.GlitchFX);
    if not v113 and not v114.IsEnabled() then
        return;
    else
        local v115 = script.GlitchTrail:Clone();
        v115.CFrame = CFrame.new(v110, v111);
        v115.Parent = workspace.GlitchParticlesFolder;
        game:GetService("TweenService"):Create(v115, TweenInfo.new(v112, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = v111
        }):Play();
        l_Debris_0:AddItem(v115, v112 + 1);
        return;
    end;
end;
v0.MakeHoneyGlob = function(_, v117, v118, v119, v120, v121) --[[ Line: 597 ]] --[[ Name: MakeHoneyGlob ]]
    -- upvalues: l_Particles_0 (copy), l_Debris_0 (copy)
    local v122 = script.HoneyGlob:Clone();
    v122.CFrame = CFrame.new(v117, v118);
    v122.Parent = l_Particles_0;
    if v120 then
        v122.TrailAttach1.ColoredTrail.Color = v120;
    end;
    if v121 then
        v122.TrailAttach1.ColoredTrail.Lifetime = v121;
    end;
    game:GetService("TweenService"):Create(v122, TweenInfo.new(v119, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = v118
    }):Play();
    l_Debris_0:AddItem(v122, v119 + 1);
end;
local v123 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(251, 255, 34)), 
    ColorSequenceKeypoint.new(0.33333, Color3.fromRGB(57, 146, 255)), 
    ColorSequenceKeypoint.new(0.66666, Color3.fromRGB(232, 52, 55)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(251, 255, 34))
});
local v124 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(251, 255, 34)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(251, 255, 34))
});
local v125 = {
    "rbxassetid://15741133443", 
    "rbxassetid://15741133233", 
    "rbxassetid://15741133637", 
    "rbxassetid://15741133341", 
    "rbxassetid://15741133796", 
    "rbxassetid://15741133558"
};
local function _() --[[ Line: 656 ]] --[[ Name: checkReduceStrobing ]]
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
end;
v0.MakeStickerGlob = function(_, v128, v129, v130, v131, v132, v133) --[[ Line: 663 ]] --[[ Name: MakeStickerGlob ]]
    -- upvalues: l_Particles_0 (copy), v124 (copy), v123 (copy), v125 (copy), l_Debris_0 (copy)
    local v134 = nil;
    local v135 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
    v134 = if v135 then script.StickerGlobReducedStrobing:Clone() else script.StickerGlob:Clone();
    v134.CFrame = CFrame.new(v128, v129);
    v134.Parent = l_Particles_0;
    if not v131 then
        v131 = if v135 then v124 else v123;
    end;
    v134.TrailAttach1.ColoredTrail.Color = v131;
    if v132 then
        v134.TrailAttach1.ColoredTrail.Lifetime = v132;
    end;
    v134.Sound.SoundId = v125[v133 or math.random(#v125)];
    v134.Sound:Play();
    game:GetService("TweenService"):Create(v134, TweenInfo.new(v130, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Position = v129
    }):Play();
    task.spawn(function() --[[ Line: 709 ]]
        -- upvalues: v130 (copy), v134 (ref)
        wait(v130);
        for _, v137 in ipairs(v134:GetChildren()) do
            if v137:IsA("ParticleEmitter") then
                v137.Rate = 0;
            end;
        end;
    end);
    l_Debris_0:AddItem(v134, v130 + 8);
end;
v0.MakeText = function(_, v139, v140, v141, v142, v143, v144, v145, v146) --[[ Line: 725 ]] --[[ Name: MakeText ]]
    -- upvalues: v8 (copy), l_TextRoot_0 (copy), l_TextLabel_0 (copy), v0 (copy), v11 (copy)
    local v147 = v8:Clone();
    if not v146 then
        v146 = l_TextRoot_0;
    end;
    v147.Parent = v146;
    v147.StudsOffsetWorldSpace = v139 - v146.Position;
    v147.TextLabel.Text = v140;
    if v142 then
        local v148 = v142 * l_TextLabel_0.Size.X.Scale;
        v147.TextLabel.Size = UDim2.new(v148, 0, v142 * l_TextLabel_0.Size.Y.Scale, 0);
    end;
    if v141 then
        v147.TextLabel.TextColor3 = v141;
    end;
    if not v143 then
        v143 = 1;
    end;
    if v144 then
        for _, v150 in ipairs(v144) do
            v0.ApplyTextEffect(v147.TextLabel, v150, v143, v147, v145, v144);
        end;
    end;
    if not v11[v147.TextLabel] then
        local l_v143_0 = v143;
        local v152 = UDim2.new(0.25 * v147.TextLabel.Size.X.Scale, 0, 0.25 * v147.TextLabel.Size.Y.Scale, 0);
        v147.TextLabel:TweenSize(v152, "In", "Back", l_v143_0, true, function() --[[ Line: 766 ]]
            -- upvalues: v144 (copy), v0 (ref), v147 (copy), v145 (copy)
            if v144 then
                for _, v154 in ipairs(v144) do
                    v0.RemoveTextEffect(v147.TextLabel, v154);
                end;
            end;
            if v145 then
                v145(v147);
            end;
            v147:Destroy();
        end);
    end;
    return v147;
end;
v0.MakeItemText = function(_, v156) --[[ Line: 792 ]] --[[ Name: MakeItemText ]]
    -- upvalues: v0 (copy)
    if v156.Category == "Pollen" then
        return v0:MakePollenText(v156);
    elseif v156.Category == "Honey" then
        return v0:MakeHoneyText(v156);
    else
        return nil;
    end;
end;
local _ = 1 / math.sqrt(199, 0.25);
local v158 = require(game.ReplicatedStorage.NumberCommas);
local v159 = require(script.PollenText);
v0.MakePollenText = function(_, v161) --[[ Line: 822 ]] --[[ Name: MakePollenText ]]
    -- upvalues: v0 (copy), v159 (copy)
    local v162 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v163 = nil;
    if v162.Settings then
        v163 = v162.Settings.PollenTextLarge;
    end;
    if v163 then
        return v0:MakePollenTextOld(v161);
    else
        local l_Pos_0 = v161.Pos;
        if l_Pos_0 then
            if v161.StrideIndex then
                l_Pos_0 = Vector3.new(l_Pos_0.X, l_Pos_0.Y + 2 * (v161.StrideIndex - 1), l_Pos_0.Z);
            end;
            v161.Pos = l_Pos_0;
        end;
        return v159.MakeAbbreviatedText(v161);
    end;
end;
v0.MakePollenTextOld = function(_, v166) --[[ Line: 852 ]] --[[ Name: MakePollenTextOld ]]
    -- upvalues: v158 (copy), v0 (copy)
    local l_Pos_1 = v166.Pos;
    if not l_Pos_1 then
        return;
    else
        if v166.OldStride then
            l_Pos_1 = Vector3.new(l_Pos_1.X, l_Pos_1.Y + v166.OldStride, l_Pos_1.Z);
        end;
        local v168 = nil;
        v168 = if v166.RawAmount then v166.RawAmount else v166.Amount;
        local v169 = nil;
        if v166.Color ~= nil then
            if v166.Color == "Red" then
                v169 = Color3.fromRGB(253, 95, 52);
            elseif v166.Color == "Blue" then
                v169 = Color3.fromRGB(77, 156, 255);
            end;
        end;
        local l_v168_0 = v168;
        if l_v168_0 < 1 then
            l_v168_0 = 1;
        end;
        l_v168_0 = math.pow(l_v168_0, 0.16666666666666666);
        if l_v168_0 > 3.162277660168379 then
            l_v168_0 = math.pow(l_v168_0 - 3.162277660168379, 0.8) + 3.162277660168379;
        end;
        local v171 = 0.4 + l_v168_0;
        local v172 = nil;
        v172 = if v168 < 1000 then "+" .. v168 else "+" .. v158(v168);
        local v173 = 1;
        local v174 = nil;
        if v166.Crit then
            if v166.SuperCrit then
                v173 = 1.5;
                v174 = {
                    "SuperCrit"
                };
            else
                v173 = 1.25;
                v174 = {
                    "Crit"
                };
            end;
        end;
        local v175 = v0:MakeText(l_Pos_1, v172, v169, v171, v173, v174);
        if v166.Crit then
            v175.TextLabel.Font = "SourceSansBold";
        end;
        return v175;
    end;
end;
local v176 = {};
local v177 = {};
local l_Part_1 = Instance.new("Part");
l_Part_1.Size = Vector3.new(0.5, 0.5, 0.5, 0);
local _ = Vector3.new(0, l_Part_1:GetMass() * game.Workspace.Gravity, 0);
local function v225(v180, v181, v182) --[[ Line: 1019 ]] --[[ Name: getTextStack ]]
    -- upvalues: v176 (copy), l_Particles_0 (copy), l_TextRoot_0 (copy), v0 (copy), v3 (copy), v158 (copy)
    if not v182 then
        v182 = v176;
    end;
    local v183 = v182[v180];
    if v183 then
        return v183;
    else
        if v181 == nil then
            v181 = {};
        end;
        local l_PadY_0 = v181.PadY;
        local l_StrideY_0 = v181.StrideY;
        local l_MaxOffset_0 = v181.MaxOffset;
        local l_Duration_0 = v181.Duration;
        local l_Color_0 = v181.Color;
        local v189 = v181.OnTop or false;
        local l_LockToPart_0 = v181.LockToPart;
        if not l_PadY_0 then
            l_PadY_0 = 5;
        end;
        if not l_StrideY_0 then
            l_StrideY_0 = 0.8;
        end;
        if not l_MaxOffset_0 then
            l_MaxOffset_0 = 8;
        end;
        if not l_Duration_0 then
            l_Duration_0 = 1;
        end;
        if not l_Color_0 then
            l_Color_0 = Color3.fromRGB(0, 0, 0);
        end;
        v183 = {
            Active = true, 
            OnTop = v189
        };
        v182[v180] = v183;
        local v191 = nil;
        if l_LockToPart_0 then
            local l_Part_2 = Instance.new("Part");
            l_Part_2.Transparency = 1;
            l_Part_2.CanCollide = false;
            l_Part_2.Size = Vector3.new(0.5, 0.5, 0.5, 0);
            l_Part_2.CFrame = CFrame.new(v180.Position);
            l_Part_2.Parent = l_Particles_0;
            v191 = Instance.new("Attachment");
            v191.Position = Vector3.new();
            v191.Parent = v180;
            local l_Attachment_0 = Instance.new("Attachment");
            l_Attachment_0.Position = Vector3.new();
            l_Attachment_0.Parent = l_Part_2;
            local l_AlignPosition_0 = Instance.new("AlignPosition");
            l_AlignPosition_0.Attachment0 = l_Attachment_0;
            l_AlignPosition_0.Attachment1 = v191;
            l_AlignPosition_0.ReactionForceEnabled = false;
            l_AlignPosition_0.Responsiveness = 200;
            l_AlignPosition_0.MaxForce = 8000;
            l_AlignPosition_0.MaxVelocity = 20000;
            l_AlignPosition_0.Parent = l_Part_2;
            local l_BodyVelocity_0 = Instance.new("BodyVelocity");
            l_BodyVelocity_0.Velocity = Vector3.new(0, 0, 0, 0);
            l_BodyVelocity_0.MaxForce = Vector3.new(1000, 1000, 1000, 0);
            l_BodyVelocity_0.P = 100;
            l_BodyVelocity_0.Parent = l_Part_2;
            v183.RootPart = l_Part_2;
        else
            v183.RootPart = l_TextRoot_0;
        end;
        local v196 = 0;
        local v197 = 0;
        local function v199(_) --[[ Line: 1153 ]] --[[ Name: textEndCallback ]]
            -- upvalues: v196 (ref), v182 (ref), v180 (copy), v183 (ref), l_TextRoot_0 (ref), v191 (ref)
            v196 = v196 - 1;
            if v196 <= 0 then
                v182[v180] = nil;
                v183.Active = false;
                if v183.RootPart ~= l_TextRoot_0 then
                    v183.RootPart:Destroy();
                    v183.RootPart = nil;
                    if v191 then
                        v191:Destroy();
                        v191 = nil;
                    end;
                end;
            end;
        end;
        if l_LockToPart_0 then

        end;
        v183.Push = function(v200, v201, v202, v203, v204) --[[ Line: 1242 ]] --[[ Name: Push ]]
            -- upvalues: v180 (copy), l_Duration_0 (ref), l_Color_0 (ref), l_PadY_0 (ref), l_StrideY_0 (ref), v197 (ref), v196 (ref), l_MaxOffset_0 (ref), v0 (ref), v199 (copy), v183 (ref)
            if not v180 or not v180.Parent then
                return;
            else
                if not v203 then
                    v203 = l_Duration_0;
                end;
                if not v201 then
                    v201 = l_Color_0;
                end;
                local v205 = v180.Position + Vector3.new(0, l_PadY_0 + l_StrideY_0 * v197, 0);
                v196 = v196 + 1;
                v197 = v197 + 1;
                if l_MaxOffset_0 < v197 then
                    v197 = 0;
                end;
                local v206 = v0:MakeText(v205, v200, v201, v202, v203, v204, v199, v183.RootPart);
                if v183.OnTop then
                    v206.AlwaysOnTop = true;
                end;
                return v206;
            end;
        end;
        local l_MinSize_0 = v181.MinSize;
        local l_MaxSize_0 = v181.MaxSize;
        local l_MinValue_0 = v181.MinValue;
        local l_MineValue_0 = v181.MineValue;
        if not l_MinSize_0 then
            l_MinSize_0 = 0.5;
        end;
        if not l_MaxSize_0 then
            l_MaxSize_0 = 1.5;
        end;
        if not l_MinValue_0 then
            l_MinValue_0 = 5;
        end;
        if not l_MineValue_0 then
            l_MineValue_0 = 1000;
        end;
        local v211 = l_MaxSize_0 - l_MinSize_0;
        local v212 = 1 / (l_MineValue_0 - l_MinValue_0);
        local v213 = v181.ValuePrefix or "";
        local v214 = v181.ValueSuffix or "";
        local l_Abbreviate_0 = v181.Abbreviate;
        v183.PushValue = function(v216, v217) --[[ Line: 1305 ]] --[[ Name: PushValue ]]
            -- upvalues: v183 (ref), v181 (ref), l_MinValue_0 (ref), l_MinSize_0 (ref), l_MineValue_0 (ref), v212 (copy), v211 (copy), v213 (ref), l_Abbreviate_0 (copy), v3 (ref), v158 (ref), v214 (ref)
            if type(v216) == "string" then
                return v183.Push(v216, v181.NilColor, v181.NilSize);
            elseif v216 == nil then
                return v183.Push(v181.NilText, v181.NilColor, v181.NilSize);
            else
                local v218 = nil;
                if v216 <= l_MinValue_0 then
                    v218 = l_MinSize_0;
                else
                    local v219 = (math.min(l_MineValue_0, v216) - l_MinValue_0) * v212;
                    v219 = v219 * v219;
                    v218 = l_MinSize_0 + v219 * v211;
                end;
                v218 = v218 + v218 * math.log10(v216) * 0.125;
                local v220 = nil;
                local v221 = nil;
                local v222 = nil;
                local v223 = nil;
                if v217 then
                    v222 = v217.Prefix;
                    v223 = v217.Color;
                    v221 = v217.Effects;
                end;
                v220 = if v222 then v222 else v213;
                local _ = nil;
                v220 = v220 .. (if l_Abbreviate_0 then v3.NumToString(v216) else if v216 < 1000 then v216 else v158(v216)) .. v214;
                return v183.Push(v220, v223, v218, nil, v221);
            end;
        end;
        return v183;
    end;
end;
local v226 = {
    Color = Color3.fromRGB(238, 195, 12), 
    ValuePrefix = "+", 
    Duration = 1, 
    PadY = 5, 
    StrideY = 0.8, 
    MaxOffset = 8, 
    MinSize = 0.75, 
    MaxSize = 1.5, 
    Abbreviate = true, 
    MinValue = 5, 
    MaxValue = 1000000
};
local v227 = {
    Color = Color3.fromRGB(238, 195, 12), 
    ValuePrefix = "+", 
    Duration = 1, 
    PadY = 5, 
    StrideY = 0.8, 
    MaxOffset = 8, 
    MinSize = 1.5, 
    MaxSize = 2.5, 
    Abbreviate = false, 
    MinValue = 5, 
    MaxValue = 1000000
};
local l_v226_0 = v226;
local function _() --[[ Line: 1453 ]] --[[ Name: getHoneyTextStackParams ]]
    -- upvalues: l_v226_0 (ref), v227 (copy), v226 (copy)
    local v229 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v230 = nil;
    if v229.Settings then
        v230 = v229.Settings.PollenTextLarge;
    end;
    if v230 then
        l_v226_0 = v227;
        return v227;
    else
        l_v226_0 = v226;
        return v226;
    end;
end;
local _ = Color3.fromRGB(252, 216, 114);
v0.MakeHoneyText = function(_, v234) --[[ Line: 1474 ]] --[[ Name: MakeHoneyText ]]
    -- upvalues: l_Particles_0 (copy), l_Debris_0 (copy), v225 (copy), l_v226_0 (ref), v227 (copy), v226 (copy), v177 (copy)
    local _ = v234.Pos;
    local l_Amount_0 = v234.Amount;
    local l_Part_3 = v234.Part;
    if v234.Pos then
        local l_Part_4 = Instance.new("Part");
        l_Part_4.Transparency = 1;
        l_Part_4.Anchored = true;
        l_Part_4.CanCollide = false;
        l_Part_4.Position = v234.Pos;
        l_Part_4.Parent = l_Particles_0;
        l_Part_3 = l_Part_4;
        l_Debris_0:AddItem(l_Part_4, 3);
    end;
    if not l_Part_3 then
        local l_Character_0 = game:GetService("Players").LocalPlayer.Character;
        if not l_Character_0 then
            return;
        else
            l_Part_3 = l_Character_0.PrimaryPart;
        end;
    end;
    local v240 = nil;
    if v234.Conversion then
        v240 = {
            Prefix = "\226\135\132", 
            Effects = {
                "Shimmer"
            }
        };
    end;
    local l_v225_0 = v225;
    local l_l_Part_3_0 = l_Part_3;
    local v243 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v244 = nil;
    if v243.Settings then
        v244 = v243.Settings.PollenTextLarge;
    end;
    local v245;
    if v244 then
        l_v226_0 = v227;
        v245 = v227;
    else
        l_v226_0 = v226;
        v245 = v226;
    end;
    l_v225_0(l_l_Part_3_0, v245, v177).PushValue(l_Amount_0, v240);
end;
local v246 = {
    Color = Color3.fromRGB(255, 40, 40), 
    Duration = 1, 
    PadY = 10, 
    StrideY = 2.25, 
    MaxOffset = 8, 
    MinSize = 1.75, 
    MaxSize = 12, 
    MinValue = 1, 
    MaxValue = 30, 
    ValuePrefix = "-", 
    OnTop = true, 
    NilText = "MISS", 
    NilColor = Color3.fromRGB(200, 200, 200), 
    NilSize = 2
};
v0.MakeDamageText = function(_, v248, v249, v250, v251, v252, v253) --[[ Line: 1571 ]] --[[ Name: MakeDamageText ]]
    -- upvalues: v246 (copy), v225 (copy)
    if v251 then
        v246.LockToPart = true;
    end;
    local v254 = nil;
    if v248:IsA("Model") then
        v254 = v248:FindFirstChild("Head");
        if not v254 then
            return;
        end;
    else
        v254 = v248;
    end;
    local v255 = v225(v254, v246);
    v246.LockToPart = false;
    local v256 = nil;
    if v252 then
        v256 = {
            Effects = {
                "SuperCrit"
            }
        };
    elseif v250 then
        v256 = {
            Effects = {
                "Crit"
            }
        };
    end;
    if v253 then
        v249 = "DODGE";
    end;
    v255.PushValue(v249, v256);
end;
local v257 = {
    Color = Color3.fromRGB(249, 134, 255), 
    Duration = 2.25, 
    PadY = 3, 
    StrideY = 1, 
    MaxOffset = 8, 
    MinSize = 1, 
    MaxSize = 5, 
    MinValue = 1, 
    MaxValue = 10, 
    ValuePrefix = "+", 
    ValueSuffix = "\240\159\146\150", 
    NilText = "MISS", 
    NilColor = Color3.fromRGB(200, 200, 200), 
    Nilsize = 3
};
v0.MakeBondText = function(_, v259, v260, v261) --[[ Line: 1643 ]] --[[ Name: MakeBondText ]]
    -- upvalues: v225 (copy), v257 (copy)
    local v262 = v225(v259, v257);
    local v263 = nil;
    if v261 then
        v263 = {
            Effects = {
                "Crit"
            }
        };
    end;
    v262.PushValue(v260, v263);
end;
v0.MakeWarningDisk = function(v264, v265, v266, v267) --[[ Line: 1662 ]] --[[ Name: MakeWarningDisk ]]
    -- upvalues: l_Particles_0 (copy), l_Debris_0 (copy)
    if not v265 then
        v265 = 10;
    end;
    if not v266 then
        v266 = 2;
    end;
    local v268 = script.WarningDisk:Clone();
    v268.CFrame = CFrame.new(v264);
    local v269 = v265 + v265;
    v268.Size = Vector3.new(v269, 0.4, v269);
    v268.Transparency = 1;
    v268.Parent = l_Particles_0;
    if v267 then
        v268.Color = v267;
    end;
    local v270 = TweenInfo.new(v266, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    game:GetService("TweenService"):Create(v268, v270, {
        Transparency = 0
    }):Play();
    l_Debris_0:AddItem(v268, v266);
    return v268;
end;
v0.MakeCrosshairDisk = function(v271, v272, v273, v274) --[[ Line: 1693 ]] --[[ Name: MakeCrosshairDisk ]]
    -- upvalues: l_Particles_0 (copy)
    if not v272 then
        v272 = 10;
    end;
    if not v273 then
        v273 = 2;
    end;
    local v275 = script.Crosshair:Clone();
    v275.CFrame = CFrame.new(v271);
    local v276 = v272 + v272;
    local v277 = Vector3.new(v276, 0.4, v276);
    v275.Size = Vector3.new(0, 0.4000000059604645, 0, 0);
    v275.Parent = l_Particles_0;
    if v274 then
        v275.Color = v274;
    end;
    local v278 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v279 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v280 = {
        Activated = false, 
        Part = v275
    };
    local l_TweenService_0 = game:GetService("TweenService");
    local v282 = l_TweenService_0:Create(v275, v278, {
        Size = v277
    });
    v282.Parent = v275;
    v282:Play();
    local v283 = l_TweenService_0:Create(v275, TweenInfo.new(v273, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Rotation = Vector3.new(0, 90 * v273, 0)
    });
    v283:Play();
    v283.Parent = v275;
    v280.RotationTween = v283;
    v282.Completed:Connect(function() --[[ Line: 1740 ]]
        -- upvalues: v273 (ref), v275 (copy), v280 (copy), v276 (copy), l_TweenService_0 (copy), v279 (copy)
        wait(v273 - 0.25);
        local v284 = require(game.ReplicatedStorage.LocalFX);
        if not v275.Parent then
            return;
        else
            local l_Position_1 = v275.Position;
            local v286 = nil;
            local v287 = nil;
            if v280.Activated then
                v275.Material = Enum.Material.Neon;
                v275.Color = Color3.fromRGB(126, 126, 126);
                local v288 = v275.Position + Vector3.new(0, 3.799999952316284, 0, 0);
                local v289 = Vector3.new(v276, 8, v276);
                local v290 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                v286 = l_TweenService_0:Create(v275, v290, {
                    Size = v289, 
                    Transparency = 1, 
                    Position = v288
                });
                v287 = Color3.fromRGB(0, 255, 17);
            else
                v286 = l_TweenService_0:Create(v275, v279, {
                    Size = Vector3.new(0, 0.4000000059604645, 0, 0), 
                    Transparency = 0.5
                });
                v287 = Color3.fromRGB(255, 29, 32);
            end;
            v284.ClientRun("SpotlightBeam", {
                Pos = l_Position_1, 
                Radius = 4, 
                Height = 5, 
                Color = v287, 
                Dur = 0.25
            });
            v286.Parent = v275;
            v286:Play();
            v286.Completed:Connect(function() --[[ Line: 1785 ]]
                -- upvalues: v275 (ref)
                v275:Destroy();
            end);
            return;
        end;
    end);
    return v280;
end;
return v0;
local v0 = {};
local v1 = require(game.ReplicatedStorage.BeeStats);
local v2 = require(game.ReplicatedStorage.BeeTypes);
local l_Bees_0 = workspace:WaitForChild("Bees");
local v4 = false;
local v5 = {};
local v6 = {};
v0.Init = function() --[[ Line: 19 ]] --[[ Name: Init ]]
    -- upvalues: v4 (ref), v5 (ref), v0 (copy), v6 (copy)
    if v4 then
        return;
    else
        v4 = true;
        local v7 = require(script.LocalBeeAnimator);
        v7.Init();
        local v8 = require(game.ReplicatedStorage.ParticleManager);
        local v9 = require(game.ReplicatedStorage.Events);
        v9.ClientListen("BeeBuffSparkles", function(v10, v11, v12) --[[ Line: 36 ]]
            -- upvalues: v5 (ref), v8 (copy)
            for _, v14 in pairs(v5) do
                if v14.OwnerID == v10 then
                    v8.CreateSparkles(v14.Body, nil, v12);
                    v8.CreateSparkles(v14.Body, v11, v12);
                end;
            end;
        end);
        v9.ClientListen("BeeSparkles", function(v15, v16, v17) --[[ Line: 49 ]]
            -- upvalues: v5 (ref), v8 (copy)
            local v18 = v5[v15];
            if not v18 then
                return;
            else
                v8.CreateSparkles(v18.Body, v16, v17);
                return;
            end;
        end);
        v9.ClientListen("BeeConversionLink", function(v19, v20, v21) --[[ Line: 57 ]]
            -- upvalues: v5 (ref)
            local v22 = v5[v19];
            if not v22 or not v22.Body then
                return;
            else
                local l_Attachment_0 = v22.Body:FindFirstChild("Attachment");
                if not l_Attachment_0 then
                    return;
                elseif not v20 then
                    local l_HoneyBeam_0 = l_Attachment_0:FindFirstChild("HoneyBeam");
                    if l_HoneyBeam_0 then
                        l_HoneyBeam_0:Destroy();
                    end;
                    return;
                else
                    require(game.ReplicatedStorage.ParticleTools):MakeHoneyStream(l_Attachment_0, v20, v21);
                    return;
                end;
            end;
        end);
        v9.ClientListen("BeeUpdateAppearance", function(v25, v26) --[[ Line: 84 ]]
            -- upvalues: v5 (ref), v0 (ref)
            local v27 = v5[v25];
            if not v27 then
                return;
            else
                v27.File = v26;
                v0.UpdateAppearance(v27);
                return;
            end;
        end);
        v9.ClientListen("BeeFlameHeatParticles", function(v28, v29) --[[ Line: 91 ]]
            -- upvalues: v6 (ref)
            local v30 = v6[v28];
            if not v30 then
                return;
            else
                for _, v32 in ipairs(v30) do
                    if v32.File.Type == "Spicy" and v32.Body and v32.Body:FindFirstChild("SmokeAttach") and v32.Body.SmokeAttach:FindFirstChild("Smoke") then
                        v32.Body.SmokeAttach.Smoke.Rate = v29;
                    end;
                end;
                return;
            end;
        end);
        local v33 = 0;
        game:GetService("RunService").RenderStepped:Connect(function(v34) --[[ Line: 128 ]]
            -- upvalues: v33 (ref), v5 (ref), v6 (ref), v7 (copy), v0 (ref)
            v33 = v33 + v34;
            if v33 < 0.016129032258064516 then
                return;
            else
                local l_v33_0 = v33;
                v33 = 0;
                local v36 = {};
                local v37 = 0;
                for v38, v39 in pairs(v5) do
                    if not v39.FlyingEntity.Alive then
                        if v39.Body then
                            v39.Body:Destroy();
                            v39.Body = nil;
                        end;
                        if v39.OwnerID then
                            local v40 = v6[v39.OwnerID];
                            if v40 then
                                local v41 = table.find(v40, v39);
                                if v41 then
                                    table.remove(v40, v41);
                                    if #v40 <= 0 then
                                        v6[v39.OwnerID] = nil;
                                    end;
                                end;
                            end;
                        end;
                    else
                        v36[v38] = v39;
                        v37 = v37 + 1;
                    end;
                end;
                local v42 = table.create(v37);
                local v43 = table.create(v37);
                local v44 = 0;
                for _, v46 in pairs(v36) do
                    v7.Update(v46, l_v33_0);
                    local v47 = v0.UpdatePositioning(v46, l_v33_0);
                    v44 = v44 + 1;
                    v42[v44] = v46.Body;
                    v43[v44] = v47;
                end;
                workspace:BulkMoveTo(v42, v43, Enum.BulkMoveMode.FireCFrameChanged);
                v5 = v36;
                return;
            end;
        end);
        return;
    end;
end;
v0.Add = function(v48, v49) --[[ Line: 233 ]] --[[ Name: Add ]]
    -- upvalues: v0 (copy), v5 (ref), v6 (copy)
    v0.Init();
    local v50 = {
        FlyingEntity = v48, 
        File = v49.ClientParams.BeeFile, 
        OwnerID = v49.ClientParams.OwnerID, 
        Body = nil, 
        LookDirLast = Vector3.new(1, 0, 0, 0), 
        AnimState = {
            Anim = "Default", 
            Time = 0, 
            TimeStart = time(), 
            Rotation = Vector3.new()
        }, 
        DirBuffer = CFrame.new(Vector3.new(0, 0, 0, 0), (Vector3.new(1, 0, 0, 0)))
    };
    v50.Body = v0.CreateBody(v50);
    v5[v48.ID] = v50;
    if v50.OwnerID then
        local v51 = v6[v50.OwnerID];
        if not v51 then
            v51 = {};
            v6[v50.OwnerID] = v51;
        end;
        table.insert(v51, v50);
    end;
    return v50;
end;
v0.Destroy = function(_) --[[ Line: 277 ]] --[[ Name: Destroy ]]

end;
v0.UpdatePositioning = function(v53, v54) --[[ Line: 284 ]] --[[ Name: UpdatePositioning ]]
    local l_FlyingEntity_0 = v53.FlyingEntity;
    local _ = v53.Body;
    local l_Pos_0 = l_FlyingEntity_0.Pos;
    local v58 = nil;
    if l_FlyingEntity_0.Moving then
        v58 = l_FlyingEntity_0.MoveDir;
    end;
    if not v58 then
        v58 = if l_FlyingEntity_0.FacingPart then l_FlyingEntity_0.FacingPart.Position - l_Pos_0 else if l_FlyingEntity_0.Facing then l_FlyingEntity_0.Facing else v53.LookDirLast;
    end;
    if v58 then
        v53.LookDirLast = v58;
    end;
    local v59 = CFrame.new(Vector3.new(0, 0, 0, 0), v58);
    if v53.AnimRot then
        v59 = v59 * v53.AnimRot;
    end;
    v59 = v53.DirBuffer:Lerp(v59, (math.clamp(v54 / 0.1, 0, 1)));
    v53.DirBuffer = v59;
    return v59 + l_FlyingEntity_0.Pos;
end;
v0.GetByFEID = function(v60) --[[ Line: 365 ]] --[[ Name: GetByFEID ]]
    -- upvalues: v5 (ref)
    return v5[v60];
end;
v0.GetOwnerBeeArrays = function() --[[ Line: 369 ]] --[[ Name: GetOwnerBeeArrays ]]
    -- upvalues: v6 (copy)
    return v6;
end;
v0.ShowOtherPlayerBees = function() --[[ Line: 375 ]] --[[ Name: ShowOtherPlayerBees ]]

end;
v0.HideOtherPlayerBees = function() --[[ Line: 380 ]] --[[ Name: HideOtherPlayerBees ]]

end;
v0.CreateBody = function(v61, v62) --[[ Line: 393 ]] --[[ Name: CreateBody ]]
    -- upvalues: v2 (copy), v0 (copy), l_Bees_0 (copy)
    local l_Type_0 = v61.File.Type;
    local v64 = v2:Get(l_Type_0).Model:Clone();
    v61.Body = v64;
    v64.Anchored = true;
    if v64:FindFirstChild("BodyGyro") then
        v64.BodyGyro:Destroy();
    end;
    v0.UpdateAppearance(v61);
    if not v62 then
        v64.Parent = l_Bees_0;
    end;
    if l_Type_0 == "Tadpole" then
        require(script.TadpoleTailInit)(v61);
        return v64;
    else
        if l_Type_0 == "Windy" then
            require(script.WindyTailInit)(v61);
        end;
        return v64;
    end;
end;
v0.UpdateAppearance = function(v65) --[[ Line: 432 ]] --[[ Name: UpdateAppearance ]]
    -- upvalues: v2 (copy), v1 (copy)
    local l_Body_1 = v65.Body;
    local l_File_0 = v65.File;
    local l_Type_1 = l_File_0.Type;
    local v69 = v2:Get(l_Type_1);
    local v70 = nil;
    local v71 = nil;
    if l_File_0 then
        v70 = v1.HasTrait(l_File_0, "Gifted");
        v71 = v1.HasTrait(l_File_0, "FirstEdition");
    else
        v70 = false;
        v71 = false;
    end;
    local v72 = nil;
    v72 = if v70 then game.ReplicatedStorage.GiftedBeeModels:FindFirstChild(l_Type_1) else v69.Model;
    if not v72 then
        error("No protype model for " .. l_Type_1 .. " gifted: ");
    end;
    local l_FirstFlag_0 = l_Body_1:FindFirstChild("FirstFlag");
    if v71 then
        if not l_FirstFlag_0 then
            l_FirstFlag_0 = script.FirstFlag:Clone();
            l_FirstFlag_0.Parent = l_Body_1;
            local l_CFrame_0 = l_Body_1.CFrame;
            local v75 = (l_CFrame_0 + l_CFrame_0.upVector * 1) * CFrame.Angles(0, 1.5708, 0) * CFrame.Angles(3.1415, 0, 0);
            if v69.FlagOffset then
                v75 = v75 + v69.FlagOffset;
            end;
            l_FirstFlag_0:SetPrimaryPartCFrame(v75);
            require(game.ReplicatedStorage.Welder)(l_Body_1, {
                Lightweight = true, 
                CastShadow = false, 
                CanTouch = false
            });
        end;
    elseif l_FirstFlag_0 then
        l_FirstFlag_0:Destroy();
    end;
    l_Body_1.Color = v72.Color;
    l_Body_1.Material = v72.Material;
    local function v76(v77, v78) --[[ Line: 506 ]] --[[ Name: sendColors ]]
        -- upvalues: v76 (copy)
        for _, v80 in ipairs(v78:GetChildren()) do
            local l_v77_FirstChild_0 = v77:FindFirstChild(v80.Name);
            if l_v77_FirstChild_0 then
                if v80:IsA("BasePart") or v80:IsA("Union") then
                    v80.Color = l_v77_FirstChild_0.Color;
                    v80.Material = l_v77_FirstChild_0.Material;
                    v80.Reflectance = l_v77_FirstChild_0.Reflectance;
                    v80.Transparency = l_v77_FirstChild_0.Transparency;
                elseif v80:IsA("Decal") then
                    v80.Texture = l_v77_FirstChild_0.Texture;
                    v80.Color3 = l_v77_FirstChild_0.Color3;
                    v80.Transparency = l_v77_FirstChild_0.Transparency;
                elseif v80:IsA("Trail") then
                    v80.Color = l_v77_FirstChild_0.Color;
                elseif v80:IsA("Beam") then
                    v80.Color = l_v77_FirstChild_0.Color;
                elseif v80:IsA("ImageLabel") then
                    v80.Image = l_v77_FirstChild_0.Image;
                end;
                v76(l_v77_FirstChild_0, v80);
            end;
        end;
    end;
    v76(v72, l_Body_1);
    if l_Type_1 == "Windy" then
        l_Body_1.Trail1A.Wisp.Color = v72.Trail1A.Wisp.Color;
        l_Body_1.Trail2A.Wisp.Color = v72.Trail2A.Wisp.Color;
        l_Body_1.Trail3A.Wisp.Color = v72.Trail3A.Wisp.Color;
        l_Body_1.Trail4A.Wisp.Color = v72.Trail4A.Wisp.Color;
    elseif l_Type_1 == "Tadpole" then
        l_Body_1.TailAttach1.Beam.Color = v72.TailAttach1.Beam.Color;
        l_Body_1.TailAttach2.Beam.Color = v72.TailAttach2.Beam.Color;
        l_Body_1.SegBeam3.Color = v72.SegBeam3.Color;
    elseif l_Type_1 == "Digital" then

    end;
    local v82 = nil;
    v82 = if l_File_0 then l_File_0.Lvl else 1;
    if v82 == 1 then
        l_Body_1.Wings.Decal.Transparency = 1;
    else
        l_Body_1.Wings.Decal.Transparency = 0;
        local l_script_FirstChild_0 = script:FindFirstChild("Wings" .. v82);
        if l_script_FirstChild_0 then
            l_Body_1.Wings.Decal.Texture = l_script_FirstChild_0.Texture;
        end;
        if l_File_0 and l_File_0.Mutas then
            local v84 = require(game.ReplicatedStorage.BeeStats.BeeMutations);
            for v85, _ in pairs(l_File_0.Mutas) do
                local v87 = v84.GetMutationDef(v85);
                if v87 then
                    l_Body_1.Wings.Decal.Color3 = v87.Color or Color3.fromRGB(255, 255, 255);
                end;
            end;
        else
            l_Body_1.Wings.Decal.Color3 = Color3.fromRGB(255, 255, 255);
        end;
    end;
    local v88 = require(game.ReplicatedStorage.BeeStats).GetBeequip(l_File_0);
    local v89 = nil;
    if v88 then
        v89 = v88:GetType();
    end;
    local v90 = nil;
    local l_BeequipType_0 = l_Body_1:FindFirstChild("BeequipType");
    if l_BeequipType_0 then
        v90 = l_BeequipType_0.Value;
    end;
    if v89 ~= v90 then
        if v90 then
            local function v92(v93) --[[ Line: 669 ]] --[[ Name: removeBeequipParts ]]
                -- upvalues: v92 (copy)
                for _, v95 in ipairs(v93:GetChildren()) do
                    v92(v95);
                end;
                if v93:FindFirstChild("BeequipPart") then
                    v93:Destroy();
                end;
            end;
            v92(l_Body_1);
        end;
        if v89 then
            if not l_BeequipType_0 then
                l_BeequipType_0 = Instance.new("StringValue");
                l_BeequipType_0.Name = "BeequipType";
                l_BeequipType_0.Parent = l_Body_1;
            end;
            l_BeequipType_0.Value = v89;
            local l_v88_TypeDef_0 = v88:GetTypeDef();
            if l_v88_TypeDef_0.ModelAdd then
                l_v88_TypeDef_0.ModelAdd(l_Body_1);
                return;
            end;
        elseif l_BeequipType_0 then
            l_BeequipType_0:Destroy();
        end;
    end;
end;
v0.HideBeesFolder = function() --[[ Line: 708 ]] --[[ Name: HideBeesFolder ]]
    -- upvalues: l_Bees_0 (copy)
    local function v97(v98) --[[ Line: 710 ]] --[[ Name: hidePart ]]
        -- upvalues: v97 (copy)
        if v98:IsA("BasePart") or v98:IsA("Decal") then
            v98.LocalTransparencyModifier = 1;
        end;
        for _, v100 in pairs(v98:GetChildren()) do
            v97(v100);
        end;
    end;
    v97(l_Bees_0);
end;
v0.ShowBeesFolder = function() --[[ Line: 723 ]] --[[ Name: ShowBeesFolder ]]
    -- upvalues: l_Bees_0 (copy)
    local function v101(v102) --[[ Line: 726 ]] --[[ Name: showPart ]]
        -- upvalues: v101 (copy)
        if v102:IsA("BasePart") or v102:IsA("Decal") then
            v102.LocalTransparencyModifier = 0;
        end;
        for _, v104 in pairs(v102:GetChildren()) do
            v101(v104);
        end;
    end;
    v101(l_Bees_0);
end;
return v0;
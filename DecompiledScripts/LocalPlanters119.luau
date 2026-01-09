local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_Folder_0 = Instance.new("Folder");
l_Folder_0.Name = "Planters";
l_Folder_0.Parent = workspace;
local l_Size_0 = script.PlanterBulbStart.Size;
local l_Size_1 = script.PlanterBulb.Size;
local l_Color_0 = script.PlanterBulbStart.Color;
local l_Color_1 = script.PlanterBulb.Color;
local v7 = Color3.fromRGB(186, 51, 54);
local v8 = {};
local v9 = {};
v0.AlignPlanterBulb = function(v10) --[[ Line: 37 ]] --[[ Name: AlignPlanterBulb ]]
    local l_WorldPosition_0 = v10.PotModel.Soil.BulbAttach.WorldPosition;
    local l_BulbPart_0 = v10.BulbPart;
    local v13 = l_WorldPosition_0 + Vector3.new(0, l_BulbPart_0.Size.Y * 0.5, 0);
    local l_LookVector_0 = l_BulbPart_0.CFrame.LookVector;
    l_BulbPart_0.CFrame = CFrame.new(v13, v13 + l_LookVector_0);
end;
v0.MovePlanter = function(v15, v16) --[[ Line: 57 ]] --[[ Name: MovePlanter ]]
    -- upvalues: v0 (copy)
    if not v15.Active then
        return;
    else
        v15.Pos = v16;
        local _, v18 = v15.PotModel:GetBoundingBox();
        local l_Soil_0 = v15.PotModel:FindFirstChild("Soil");
        local v20 = v16 + Vector3.new(0, 1 + v18.Y, 0);
        local l_LookVector_1 = l_Soil_0.CFrame.LookVector;
        v15.PotModel:SetPrimaryPartCFrame(CFrame.new(v20, v20 + l_LookVector_1));
        v0.AlignPlanterBulb(v15);
        return;
    end;
end;
v0.SetPlanterGrowthPercent = function(v22, v23, _) --[[ Line: 76 ]] --[[ Name: SetPlanterGrowthPercent ]]
    -- upvalues: l_Size_0 (copy), l_Size_1 (copy), v0 (copy)
    if not v22.Active then
        return;
    else
        v22.GrowthPercent = math.clamp(v23, 0, 1);
        local v25 = require(game.ReplicatedStorage.PlanterTypes);
        local v26 = v25.Get(v22.Type);
        local _ = math.pow(v23, 1.8);
        local v28 = l_Size_0:Lerp(l_Size_1 * (v26.BulbSizeFactor or 1), v23);
        local l_BulbPart_1 = v22.BulbPart;
        local l_Size_2 = l_BulbPart_1.Size;
        l_BulbPart_1.Size = v28;
        v0.AlignPlanterBulb(v22);
        v0.UpdatePlanterColor(v22);
        if not v22.IsMine then
            return;
        else
            local v31 = math.floor(v23 * 1000) * 0.1;
            v31 = require(game.ReplicatedStorage.Utils.FloatRound)(v31, 2);
            local v32 = v28 / l_Size_2;
            v22.Gui.Parent.Position = v22.Gui.Parent.Position * v32;
            local v33 = tostring(v31);
            if math.floor(v31) == v31 then
                v33 = v33 .. ".0";
            end;
            v22.Gui.Bar.TextLabel.Text = v25.Get(v22.Type).DisplayName .. " (" .. v33 .. "%)";
            v22.Gui.Bar.FillBar.Size = UDim2.new(v23, 0, 1, 0);
            if v23 >= 1 then
                v22.Gui.Bar.FillBar.BackgroundColor3 = Color3.fromRGB(31, 231, 68);
            end;
            return;
        end;
    end;
end;
v0.UpdatePlanterColor = function(v34) --[[ Line: 127 ]] --[[ Name: UpdatePlanterColor ]]
    -- upvalues: l_Color_0 (copy), l_Color_1 (copy), v7 (copy)
    if not v34.Active then
        return;
    else
        local v35 = l_Color_0:Lerp(l_Color_1, v34.GrowthPercent);
        local l_FieldDeg_0 = v34.FieldDeg;
        if l_FieldDeg_0 > 0.01 then
            local v37 = math.min(math.pow(l_FieldDeg_0, 0.4), 0.8);
            v35 = v35:Lerp(v7, v37);
        end;
        v34.BulbPart.Color = v35;
        return;
    end;
end;
v0.LoadPlanter = function(v38, v39, v40, v41, v42, v43, v44, v45) --[[ Line: 159 ]] --[[ Name: LoadPlanter ]]
    -- upvalues: l_Size_1 (copy), v0 (copy), l_Players_0 (copy), v9 (ref), l_Folder_0 (copy), v8 (copy)
    local v46 = {
        Active = true, 
        Pos = nil, 
        IsMine = false, 
        ActorID = v38, 
        Owner = v39, 
        Type = v41, 
        GrowthPercent = -1, 
        FieldDeg = v43 or 0, 
        Glittered = v44 or false, 
        Puffshroom = v45 or false, 
        PotModel = nil, 
        BulbPart = nil, 
        Gui = nil, 
        PotModel = require(game.ReplicatedStorage.PlanterTypes).Get(v41).PotModel:Clone()
    };
    v46.PotModel.PrimaryPart = v46.PotModel.Soil;
    local l_FirstChild_0 = v46.PotModel:FindFirstChild("RainbowTag", true);
    if l_FirstChild_0 then
        local l_Parent_0 = l_FirstChild_0.Parent;
        require(game.ReplicatedStorage.RainbowPartAnimator).AddPart(l_Parent_0, {
            SkipParticles = true
        });
    end;
    local v49 = script.PlanterBulb:Clone();
    v49.Size = l_Size_1;
    v46.BulbPart = v49;
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Name = "GrowthPercent";
    l_NumberValue_0.Value = v42;
    l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 230 ]]
        -- upvalues: v0 (ref), v46 (copy), l_NumberValue_0 (copy)
        v0.SetPlanterGrowthPercent(v46, l_NumberValue_0.Value);
    end);
    l_NumberValue_0.Parent = v46.BulbPart;
    v46.IsMine = l_Players_0.LocalPlayer == v39;
    if not v46.IsMine then
        v49["Gui Attach"]:Destroy();
    else
        v46.Gui = v46.BulbPart["Gui Attach"]["Planter Gui"];
        table.insert(v9, v46);
    end;
    v0.MovePlanter(v46, v40);
    v0.SetPlanterGrowthPercent(v46, v42);
    v46.PotModel.Parent = l_Folder_0;
    v46.BulbPart.Parent = l_Folder_0;
    if v44 then
        v46.BulbPart.Sparkles.Enabled = true;
    end;
    if v45 then
        v46.BulbPart.PuffshroomSpores.Enabled = true;
    end;
    v8[v38] = v46;
end;
v0.UnloadPlanter = function(v51) --[[ Line: 275 ]] --[[ Name: UnloadPlanter ]]
    -- upvalues: v8 (copy), v9 (ref)
    local v52 = v8[v51];
    if not v52 then
        return;
    elseif not v52.Active then
        return;
    else
        v52.Active = nil;
        v52.BulbPart:Destroy();
        v52.PotModel:Destroy();
        v8[v52.ActorID] = nil;
        local v53 = {};
        for _, v55 in ipairs(v9) do
            if v55.ActorID ~= v51 then
                table.insert(v53, v55);
            end;
        end;
        v9 = v53;
        return;
    end;
end;
v0.UpdatePlanter = function(v56, v57, v58) --[[ Line: 298 ]] --[[ Name: UpdatePlanter ]]
    -- upvalues: v8 (copy), v0 (copy)
    local v59 = v8[v56];
    if not v59 then
        return;
    elseif not v59.Active then
        return;
    else
        v59.Glittered = v59.Glittered or v58;
        v0.SetPlanterGrowthPercent(v59, v57);
        return;
    end;
end;
v0.RegisterListeners = function() --[[ Line: 312 ]] --[[ Name: RegisterListeners ]]
    -- upvalues: v0 (copy), v8 (copy)
    local v60 = require(game.ReplicatedStorage.Events);
    v60.ClientListen("PlanterModelLoad", function(v61, v62, v63, v64, v65, v66, v67, v68) --[[ Line: 318 ]]
        -- upvalues: v0 (ref)
        v0.LoadPlanter(v61, v62, v63, v64, v65, v66, v67, v68);
    end);
    v60.ClientListen("PlanterModelUnload", function(v69) --[[ Line: 322 ]]
        -- upvalues: v0 (ref)
        v0.UnloadPlanter(v69);
    end);
    local l_TweenService_0 = game:GetService("TweenService");
    local v71 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    v60.ClientListen("PlanterModelGrow", function(v72, v73, v74, v75, v76) --[[ Line: 329 ]]
        -- upvalues: v8 (ref), l_TweenService_0 (copy), v71 (copy)
        local v77 = v8[v72];
        if not v77 or not v77.Active then
            return;
        else
            if v74 and not v77.BulbPart.Sparkles.Enabled then
                v77.BulbPart.Sparkles.Enabled = true;
            end;
            if v76 then
                v77.BulbPart.PuffshroomSpores.Enabled = true;
            end;
            if not v73 then
                return;
            else
                v77.FieldDeg = v75;
                l_TweenService_0:Create(v77.BulbPart.GrowthPercent, v71, {
                    Value = v73
                }):Play();
                return;
            end;
        end;
    end);
end;
v0.AnimatePlacement = function(_) --[[ Line: 376 ]] --[[ Name: AnimatePlacement ]]

end;
v0.AnimateCollection = function(_) --[[ Line: 380 ]] --[[ Name: AnimateCollection ]]

end;
v0.CheckForNearbyHarvestablePlanters = function(v80, v81) --[[ Line: 387 ]] --[[ Name: CheckForNearbyHarvestablePlanters ]]
    -- upvalues: v9 (ref)
    local v82 = nil;
    v82 = if v81 then v81 * v81 else 144;
    for _, v84 in ipairs(v9) do
        if v84.Active and not v84.Collected and v84.GrowthPercent >= 5.0E-5 then
            local v85 = v80 - v84.Pos;
            if v85:Dot(v85) <= v82 then
                return v84;
            end;
        end;
    end;
    return nil;
end;
v0.PromptCollect = function(v86) --[[ Line: 410 ]] --[[ Name: PromptCollect ]]
    -- upvalues: v8 (copy)
    local v87 = v8[v86];
    if not v87 or not v87.Active then
        return false;
    elseif v87.Collected then
        return false;
    elseif require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
        return;
    elseif v87.GrowthPercent < 1 and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Harvest the Planter before it's done growing?") then
        return;
    else
        v87.Collected = true;
        require(game.ReplicatedStorage.Events).ClientCall("PlanterModelCollect", v86);
        return;
    end;
end;
return v0;
local v0 = {};
local v1 = nil;
v0.Init = function() --[[ Line: 6 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        return;
    else
        v1 = {};
        local v2 = 0;
        game:GetService("RunService").RenderStepped:Connect(function(v3) --[[ Line: 16 ]]
            -- upvalues: v2 (ref), v1 (ref), v0 (ref)
            v2 = v2 + v3;
            if v2 >= 0.008333333333333333 then
                local l_v2_0 = v2;
                v2 = 0;
                if #v1 <= 0 then
                    return;
                else
                    v0._UpdateAnimationCache(l_v2_0);
                    local v5 = false;
                    for _, v7 in ipairs(v1) do
                        if not v0.Update(v7, l_v2_0) then
                            v7.Active = false;
                            v5 = true;
                        end;
                    end;
                    if v5 then
                        local v8 = {};
                        for _, v10 in ipairs(v1) do
                            if v10.Active then
                                table.insert(v8, v10);
                            else
                                v10.Model:Destroy();
                            end;
                        end;
                        v1 = v8;
                    end;
                end;
            end;
        end);
        return;
    end;
end;
v0.Add = function(v11, v12) --[[ Line: 59 ]] --[[ Name: Add ]]
    -- upvalues: v0 (copy), v1 (ref)
    v0.Init();
    local v13 = {
        Active = true, 
        Entity = v11, 
        LastDir3D = Vector3.new(1, 0, 0, 0), 
        LookDirLast = Vector3.new(1, 0, 0, 0), 
        Age = 0
    };
    if v12 and v12.ClientParams and v12.ClientParams.Party then
        v13.Model = script["Party Mechsquito"]:Clone();
    else
        v13.Model = script.Mechsquito:Clone();
    end;
    v0.Update(v13, 0);
    v13.Model.Parent = workspace;
    local l_SoundBuzz_0 = v13.Model.Body.SoundBuzz;
    l_SoundBuzz_0.PlaybackSpeed = 1 + math.random() * 0.2;
    l_SoundBuzz_0:Play();
    v11.Part.Transparency = 1;
    table.insert(v1, v13);
end;
local v15 = 0;
local v16 = CFrame.Angles(0, 0, 0);
local v17 = CFrame.Angles(0, 0, 0);
v0._UpdateAnimationCache = function(v18) --[[ Line: 102 ]] --[[ Name: _UpdateAnimationCache ]]
    -- upvalues: v15 (ref), v16 (ref), v17 (ref)
    v15 = v15 + v18;
    local v19 = 6.283185307179586 * v18;
    v16 = CFrame.Angles(0, v19, 0);
    v17 = CFrame.Angles(0, -v19, 0);
end;
v0.Update = function(v20, _) --[[ Line: 109 ]] --[[ Name: Update ]]
    -- upvalues: v16 (ref), v17 (ref)
    if not v20.Entity or not v20.Entity.Alive then
        return false;
    else
        local l_Model_0 = v20.Model;
        local l_Entity_0 = v20.Entity;
        local l_Pos_0 = l_Entity_0.Pos;
        local v25 = nil;
        if l_Entity_0.Moving then
            v25 = l_Entity_0.LookDir;
        elseif l_Entity_0.FacingPart then
            v25 = l_Entity_0.FacingPart.Position - l_Pos_0;
        end;
        local v26 = nil;
        if not v25 then
            v26 = v20.LookDirLast;
        elseif v25:FuzzyEq(v20.LastDir3D) then
            v26 = v20.LookDirLast;
        else
            local l_Unit_0 = Vector2.new(v25.X, v25.Z).Unit;
            local l_Magnitude_0 = l_Unit_0.Magnitude;
            if l_Magnitude_0 and l_Magnitude_0 > 0.5 then
                v20.LastDir3D = v25;
                v26 = Vector3.new(l_Unit_0.X, 0, l_Unit_0.Y);
                v20.LookDirLast = v26;
            else
                v26 = v20.LookDirLast;
            end;
        end;
        l_Model_0:PivotTo((CFrame.new(l_Pos_0, l_Pos_0 + v26)));
        local l_WingRight_0 = l_Model_0.WingRight;
        l_WingRight_0.CFrame = l_WingRight_0.CFrame * v16;
        l_WingRight_0 = l_Model_0.WingLeft;
        l_WingRight_0.CFrame = l_WingRight_0.CFrame * v17;
        return true;
    end;
end;
v0.UpdateOld = function(v30, v31) --[[ Line: 170 ]] --[[ Name: UpdateOld ]]
    if not v30.Entity or not v30.Entity.Alive then
        return false;
    else
        local l_Model_1 = v30.Model;
        local l_Entity_1 = v30.Entity;
        v30.Age = v30.Age + v31;
        local l_Pos_1 = l_Entity_1.Pos;
        local v35 = nil;
        if l_Entity_1.Moving then
            v35 = l_Entity_1.LookDir;
        end;
        if not v35 and l_Entity_1.FacingPart then
            v35 = (l_Entity_1.FacingPart.Position - l_Pos_1).Unit;
        end;
        if v35 then
            v35 = Vector3.new(v35.X, 0, v35.Z);
        end;
        if not v35 then
            v35 = v30.LookDirLast;
        end;
        v30.LookDirLast = v35;
        l_Model_1:SetPrimaryPartCFrame((CFrame.new(l_Pos_1, l_Pos_1 + v35)));
        local v36 = 6.283185307179586 * v31;
        local l_WingRight_1 = l_Model_1.WingRight;
        l_WingRight_1.CFrame = l_WingRight_1.CFrame * CFrame.Angles(0, v36, 0);
        l_WingRight_1 = l_Model_1.WingLeft;
        l_WingRight_1.CFrame = l_WingRight_1.CFrame * CFrame.Angles(0, -v36, 0);
        return true;
    end;
end;
return v0;
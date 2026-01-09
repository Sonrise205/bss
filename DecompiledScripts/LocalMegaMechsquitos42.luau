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
        Age = 0, 
        ModelDirLast = Vector3.new(1, 0, 0, 0)
    };
    if v12 and v12.ClientParams and v12.ClientParams.Party then
        v13.Model = script["Party Mega Mechsquito"]:Clone();
    else
        v13.Model = script["Mega Mechsquito"]:Clone();
    end;
    v0.Update(v13, 0);
    v13.Model.Parent = workspace;
    local l_SoundBuzz_0 = v13.Model.Body.SoundBuzz;
    l_SoundBuzz_0.PlaybackSpeed = 0.45 + math.random() * 0.1;
    l_SoundBuzz_0:Play();
    v11.Part.Transparency = 1;
    table.insert(v1, v13);
end;
local v15 = 0;
local v16 = CFrame.Angles(0, 0, 0);
local v17 = CFrame.Angles(0, 0, 0);
local v18 = CFrame.Angles(0, 0, 0);
v0._UpdateAnimationCache = function(v19) --[[ Line: 104 ]] --[[ Name: _UpdateAnimationCache ]]
    -- upvalues: v15 (ref), v16 (ref), v17 (ref), v18 (ref)
    v15 = v15 + v19;
    local v20 = 4.886921905584122 * v19;
    v16 = CFrame.Angles(0, v20, 0);
    v17 = CFrame.Angles(0, -v20, 0);
    v20 = 4.886921905584122 * v19 * 0.5;
    v18 = CFrame.Angles(0, v20, 0);
end;
v0.Update = function(v21, v22) --[[ Line: 116 ]] --[[ Name: Update ]]
    -- upvalues: v16 (ref), v17 (ref), v18 (ref)
    if not v21.Entity or not v21.Entity.Alive then
        return false;
    else
        local l_Model_0 = v21.Model;
        local l_Entity_0 = v21.Entity;
        local l_Pos_0 = l_Entity_0.Pos;
        local v26 = nil;
        if l_Entity_0.Moving then
            v26 = l_Entity_0.LookDir;
        elseif l_Entity_0.FacingPart then
            v26 = l_Entity_0.FacingPart.Position - l_Pos_0;
        end;
        local v27 = nil;
        if not v26 then
            v27 = v21.LookDirLast;
        elseif v26:FuzzyEq(v21.LastDir3D) then
            v27 = v21.LookDirLast;
        else
            local l_Unit_0 = Vector2.new(v26.X, v26.Z).Unit;
            local l_Magnitude_0 = l_Unit_0.Magnitude;
            if l_Magnitude_0 and l_Magnitude_0 > 0.5 then
                v21.LastDir3D = v26;
                v27 = Vector3.new(l_Unit_0.X, 0, l_Unit_0.Y);
                v21.LookDirLast = v27;
            else
                v27 = v21.LookDirLast;
            end;
        end;
        local l_Unit_1 = v21.ModelDirLast:Lerp(v27, 10 * v22).Unit;
        if l_Unit_1.X ~= l_Unit_1.X or l_Unit_1.Z ~= l_Unit_1.Z then
            l_Unit_1 = v21.ModelDirLast;
        end;
        v21.ModelDirLast = l_Unit_1;
        l_Model_0:PivotTo((CFrame.new(l_Pos_0, l_Pos_0 + l_Unit_1)));
        local l_WingRight_0 = l_Model_0.WingRight;
        l_WingRight_0.CFrame = l_WingRight_0.CFrame * v16;
        l_WingRight_0 = l_Model_0.WingLeft;
        l_WingRight_0.CFrame = l_WingRight_0.CFrame * v17;
        l_WingRight_0 = l_Model_0.CogBack;
        l_WingRight_0.CFrame = l_WingRight_0.CFrame * v18;
        return true;
    end;
end;
return v0;
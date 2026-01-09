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
v0.Add = function(v11, v12) --[[ Line: 57 ]] --[[ Name: Add ]]
    -- upvalues: v0 (copy), v1 (ref)
    v0.Init();
    local v13 = {
        Active = true, 
        Entity = v11, 
        LastDir3D = Vector3.new(1, 0, 0, 0), 
        LookDirLast = Vector3.new(1, 0, 0, 0), 
        Age = 0
    };
    if v12.ClientParams and v12.ClientParams.Gold then
        v13.Model = script["Gold Cogmower"]:Clone();
    elseif v12.ClientParams and v12.ClientParams.Party then
        v13.Model = script["Party Cogmower"]:Clone();
    else
        v13.Model = script.Cogmower:Clone();
    end;
    v13.Model.Parent = workspace;
    local l_SoundRun_0 = v13.Model.Body.SoundRun;
    l_SoundRun_0.PlaybackSpeed = 0.95 + math.random() * 0.1;
    l_SoundRun_0:Play();
    v0.Update(v13, 0);
    v11.Part.Transparency = 1;
    table.insert(v1, v13);
end;
v0.Update = function(v15, v16) --[[ Line: 98 ]] --[[ Name: Update ]]
    if not v15.Entity or not v15.Entity.Alive then
        return false;
    else
        local l_Model_0 = v15.Model;
        local l_Entity_0 = v15.Entity;
        v15.Age = v15.Age + v16;
        local l_Pos_0 = l_Entity_0.Pos;
        local v20 = nil;
        if l_Entity_0.Moving then
            v20 = l_Entity_0.LookDir;
        end;
        local v21 = nil;
        if not v20 then
            v21 = v15.LookDirLast;
        elseif v20:FuzzyEq(v15.LastDir3D) then
            v21 = v15.LookDirLast;
        else
            local l_Unit_0 = Vector3.new(v20.X, 0, v20.Z).Unit;
            local l_Magnitude_0 = l_Unit_0.Magnitude;
            if l_Magnitude_0 and l_Magnitude_0 > 0.5 then
                v15.LastDir3D = v20;
                v21 = l_Unit_0;
                v15.LookDirLast = v21;
            else
                v21 = v15.LookDirLast;
            end;
        end;
        l_Model_0:SetPrimaryPartCFrame((CFrame.new(l_Pos_0, l_Pos_0 + v21)));
        local v24 = 3.9269908169872414 * v16;
        local l_CogInner_0 = l_Model_0.CogInner;
        l_CogInner_0.CFrame = l_CogInner_0.CFrame * CFrame.Angles(0, v24 * -0.333, 0);
        l_CogInner_0 = l_Model_0.CogOuter;
        l_CogInner_0.CFrame = l_CogInner_0.CFrame * CFrame.Angles(0, v24, 0);
        return true;
    end;
end;
return v0;
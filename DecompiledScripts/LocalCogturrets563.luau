local v0 = {};
local v1 = nil;
v0.Init = function() --[[ Line: 5 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        return;
    else
        v1 = {};
        local v2 = 0;
        game:GetService("RunService").RenderStepped:Connect(function(v3) --[[ Line: 14 ]]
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
v0.Add = function(v11, v12) --[[ Line: 54 ]] --[[ Name: Add ]]
    -- upvalues: v0 (copy), v1 (ref)
    v0.Init();
    local v13 = {
        Active = true, 
        Entity = v11, 
        LookDir3D = Vector3.new(1, 0, 0, 0), 
        LookDirLast = Vector3.new(1, 0, 0, 0), 
        Age = 0
    };
    if v12 and v12.ClientParams and v12.ClientParams.Party then
        v13.Model = script["Party Cogturret"]:Clone();
    end;
    if not v13.Model then
        v13.Model = script.Cogturret:Clone();
    end;
    v13.Model.Parent = workspace;
    v0.Update(v13, 0);
    v11.Part.Transparency = 1;
    table.insert(v1, v13);
end;
v0.Update = function(v14, v15) --[[ Line: 99 ]] --[[ Name: Update ]]
    if not v14.Entity or not v14.Entity.Alive then
        return false;
    else
        local l_Model_0 = v14.Model;
        local l_Entity_0 = v14.Entity;
        v14.Age = v14.Age + v15;
        local l_Pos_0 = l_Entity_0.Pos;
        local v19 = nil;
        if l_Entity_0.Moving then
            v19 = l_Entity_0.MoveDir;
            if math.abs(v19.X) < 0.001 and math.abs(v19.Z) < 0.001 then
                v19 = nil;
            end;
        end;
        if not v19 then
            v19 = l_Entity_0.Facing;
        end;
        local v20 = nil;
        if v19:FuzzyEq(v14.LookDir3D) then
            v20 = v14.LookDirLast;
        elseif math.abs(v19.X) < 0.001 and math.abs(v19.Z) < 0.001 then
            v20 = v14.LookDirLast;
        else
            v14.LookDir3D = v19;
            local _ = Vector2.new(v19.X, v19.Z).Unit;
            v20 = Vector3.new(v19.X, 0, v19.Z);
            v14.LookDirLast = v20;
        end;
        l_Model_0:PivotTo((CFrame.new(l_Pos_0, l_Pos_0 + v20)));
        return true;
    end;
end;
return v0;
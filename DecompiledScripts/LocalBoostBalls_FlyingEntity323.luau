local v0 = {};
local v1 = nil;
v0.Init = function() --[[ Line: 7 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        return;
    else
        v1 = {};
        local v2 = 0;
        game:GetService("RunService").RenderStepped:Connect(function(v3) --[[ Line: 17 ]]
            -- upvalues: v2 (ref), v1 (ref), v0 (ref)
            v2 = v2 + v3;
            if v2 < 0.008333333333333333 then
                return;
            else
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
                    if not v5 then
                        return;
                    else
                        local v8 = {};
                        for _, v10 in ipairs(v1) do
                            if v10.Active then
                                table.insert(v8, v10);
                            else
                                v10.Model:Destroy();
                            end;
                        end;
                        v1 = v8;
                        return;
                    end;
                end;
            end;
        end);
        return;
    end;
end;
v0.Add = function(v11) --[[ Line: 53 ]] --[[ Name: Add ]]
    -- upvalues: v0 (copy), v1 (ref)
    v0.Init();
    local v12 = {
        Active = true, 
        Entity = v11, 
        KickDirInfos = Vector3.new(0, 0, 0, 0), 
        Arrow = script.ArrowMin:Clone()
    };
    v12.Arrow.Transparency = 1;
    v12.Arrow.Name = "Arrow";
    v11.Part.Transparency = 1;
    table.insert(v1, v12);
    v12.Model = script.Coconut:Clone();
    v0.Update(v12, 0);
    v12.Model.Parent = workspace;
end;
v0.Update = function(v13, v14) --[[ Line: 82 ]] --[[ Name: Update ]]
    -- upvalues: v0 (copy)
    if not v13.Entity or not v13.Entity.Alive then
        return false;
    else
        local l_Entity_0 = v13.Entity;
        local v16 = nil;
        if l_Entity_0.Moving then
            v16 = l_Entity_0.MoveDir;
            if math.abs(v16.X) < 0.001 and math.abs(v16.Z) < 0.001 then
                v16 = nil;
            end;
        end;
        if not v16 then
            v16 = l_Entity_0.LookDirLast or Vector3.new(1, 0, 0, 0);
        end;
        local v17 = CFrame.new(l_Entity_0.Pos, l_Entity_0.Pos + v16);
        v13.Model:PivotTo(v17);
        v0.UpdateKickDir(v13, v14);
        return true;
    end;
end;
v0.UpdateKickDir = function(_, _) --[[ Line: 118 ]] --[[ Name: UpdateKickDir ]]

end;
return v0;
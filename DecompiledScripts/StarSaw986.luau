local v0 = {};
local v1 = nil;
local v2 = CFrame.Angles(0, 0, 0.20943951023931956);
v0.DestroyStar = function(v3) --[[ Line: 24 ]] --[[ Name: DestroyStar ]]
    if not v3.Part then
        return;
    else
        v3.Part:Destroy();
        v3.Part = nil;
        return;
    end;
end;
v0.UpdateStar = function(v4, v5) --[[ Line: 32 ]] --[[ Name: UpdateStar ]]
    -- upvalues: v0 (copy), v2 (copy)
    local l_Root_0 = v4.Root;
    if not l_Root_0 or not l_Root_0.Parent then
        v0.DestroyStar(v4);
        return false;
    else
        local v7 = v4.Age + v5;
        if v7 >= 30 then
            v0.DestroyStar(v4);
            return false;
        else
            v4.Age = v7;
            local v8 = (v7 - 0.05) * 4;
            local v9, v10 = require(game.ReplicatedStorage.Utils.Geom2D).RotatePoint(0, 0, 24, 0, v8);
            local v11 = l_Root_0.Position + Vector3.new(v9, 0, v10);
            v4.Part.Position = v11;
            v4.Part.CFrame = v4.Part.CFrame:ToWorldSpace(v2);
            return true;
        end;
    end;
end;
v0.Init = function() --[[ Line: 73 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        return;
    else
        v1 = {};
        local v12 = nil;
        local function v18(v13) --[[ Line: 80 ]] --[[ Name: onRenderStepped ]]
            -- upvalues: v1 (ref), v0 (ref), v12 (ref)
            local v14 = {};
            local v15 = 0;
            for v16, v17 in pairs(v1) do
                if v0.UpdateStar(v17, v13) then
                    v14[v16] = v17;
                    v15 = v15 + 1;
                end;
            end;
            if v15 > 0 then
                v1 = v14;
                return;
            else
                v12:Disconnect();
                v12 = nil;
                v1 = nil;
                return;
            end;
        end;
        v12 = game:GetService("RunService").RenderStepped:Connect(v18);
        return;
    end;
end;
v0.Run = function(v19) --[[ Line: 109 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy), v1 (ref)
    v0.Init();
    local v20 = v1[v19.Root];
    local v21 = workspace.ServerTick.Value - v19.Start;
    if v20 then
        v20.Age = v21;
        v20.Start = v19.Start;
        return v20;
    else
        v20 = {
            Root = v19.Root, 
            Start = v19.Start, 
            Age = v21
        };
        local v22 = script.Star:Clone();
        v20.Part = v22;
        v22.Parent = workspace.Particles;
        v20.Part.Sound:Play();
        v1[v19.Root] = v20;
        return v20;
    end;
end;
return v0.Run;
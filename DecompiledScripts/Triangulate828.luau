local _ = {};
local _ = require(game.ReplicatedStorage.ParticleTools);
return function(v2) --[[ Line: 5 ]] --[[ Name: run ]]
    local l_Part1_0 = v2.Part1;
    local l_FlyingEntityID_0 = v2.FlyingEntityID;
    local v5 = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(l_FlyingEntityID_0);
    if l_Part1_0 == nil or v5 == nil then
        return;
    elseif not l_Part1_0:IsDescendantOf(workspace) then
        return;
    else
        local l_RootPos_0 = v2.RootPos;
        local v7 = v2.Dur or 2;
        local v8 = 1 / v7;
        local v9 = v2.Color or script.DefaultTriColor.Value;
        local v10 = Color3.fromRGB(140, 140, 140);
        local v11 = require(game.ReplicatedStorage.Utils.TriangleMaker);
        local v12 = nil;
        local v13 = nil;
        local _ = function() --[[ Line: 49 ]] --[[ Name: destroyLastTriangle ]]
            -- upvalues: v13 (ref)
            if not v13 then
                return;
            else
                for _, v15 in ipairs(v13) do
                    v15:Destroy();
                end;
                v13 = nil;
                return;
            end;
        end;
        local v17 = 0;
        local function v28() --[[ Line: 63 ]] --[[ Name: createTriangle ]]
            -- upvalues: l_Part1_0 (copy), v5 (copy), v12 (ref), l_RootPos_0 (copy), v17 (ref), v8 (copy), v9 (copy), v10 (copy), v11 (copy), v13 (ref)
            if l_Part1_0.Parent == nil or not v5.Alive then
                v12();
                return;
            else
                local v18 = Vector3.new(l_Part1_0.Position.X, l_RootPos_0.Y, l_Part1_0.Position.Z);
                local v19 = Vector3.new(v5.Pos.X, l_RootPos_0.Y, v5.Pos.Z);
                local v20 = math.clamp(v17 * v8, 0, 1);
                local v21 = v9:Lerp(v10, v20);
                local v22 = nil;
                if v20 > 0.9 then
                    local v23 = (v20 - 0.9) / 0.09999999999999998;
                    v22 = v23 * v23;
                else
                    v22 = 0;
                end;
                local v24, v25 = v11.FromPoints(l_RootPos_0, v18, v19);
                v24.CanCollide = false;
                v24.Color = v21;
                v24.Transparency = v22;
                v24.Material = Enum.Material.Neon;
                v24.Parent = workspace.Particles;
                if v25 then
                    v25.CanCollide = false;
                    v25.Color = v21;
                    v25.Transparency = v22;
                    v25.Material = Enum.Material.Neon;
                    v25.Parent = workspace.Particles;
                end;
                if v13 then
                    for _, v27 in ipairs(v13) do
                        v27:Destroy();
                    end;
                    v13 = nil;
                end;
                if v24 then
                    if v25 then
                        v13 = {
                            v24, 
                            v25
                        };
                        return;
                    else
                        v13 = {
                            v24
                        };
                    end;
                end;
                return;
            end;
        end;
        local function v30(v29) --[[ Line: 118 ]] --[[ Name: onRenderStepped ]]
            -- upvalues: v17 (ref), v28 (copy)
            v17 = v17 + v29;
            v28();
        end;
        local v31 = game:GetService("RunService").RenderStepped:Connect(v30);
        local v32 = true;
        v12 = function() --[[ Line: 134 ]]
            -- upvalues: v32 (ref), v31 (copy), v13 (ref)
            if not v32 then
                return;
            else
                v32 = false;
                v31:Disconnect();
                if not v13 then
                    return;
                else
                    for _, v34 in ipairs(v13) do
                        v34:Destroy();
                    end;
                    v13 = nil;
                    return;
                end;
            end;
        end;
        wait(v7);
        v12();
        return;
    end;
end;
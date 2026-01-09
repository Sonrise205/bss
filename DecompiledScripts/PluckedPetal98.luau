local v0 = {};
local l_RunService_0 = game:GetService("RunService");
local l_Workspace_0 = game:GetService("Workspace");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local v5 = require(game.ReplicatedStorage.PetalTypes);
local l_Events_0 = require(l_ReplicatedStorage_0:WaitForChild("Events"));
local v7 = {};
local v8 = 0;
local v9 = 0;
local function _(v10) --[[ Line: 39 ]] --[[ Name: easeOutElastic ]]
    if v10 == 0 then
        return 0;
    elseif v10 == 1 then
        return 1;
    else
        return math.pow(2, -10 * v10) * math.sin((v10 * 10 - 0.75) * 2.0943951023931953) + 1;
    end;
end;
local function _(v12) --[[ Line: 44 ]] --[[ Name: easeInBack ]]
    return 2.70158 * v12 * v12 * v12 - 1.70158 * v12 * v12;
end;
local function v34(v14) --[[ Line: 51 ]] --[[ Name: playCaughtAnimation ]]
    -- upvalues: l_Players_0 (copy), l_Workspace_0 (copy), v9 (ref), v8 (ref), l_RunService_0 (copy)
    local l_Character_0 = l_Players_0.LocalPlayer.Character;
    local v16 = l_Character_0 and l_Character_0:FindFirstChild("HumanoidRootPart");
    if not v16 then
        v14:Destroy();
        return;
    else
        local l_Size_0 = v14.Size;
        local v18 = l_Size_0 * 2;
        local l_l_Workspace_0_ServerTimeNow_0 = l_Workspace_0:GetServerTimeNow();
        local l_Position_0 = v14.Position;
        local v21 = v16.Position.Y + 3;
        if l_Position_0.Y < v21 then
            l_Position_0 = Vector3.new(l_Position_0.X, v21, l_Position_0.Z);
        end;
        local l_l_Position_0_0 = l_Position_0;
        local l_Rotation_0 = v14.Rotation;
        local l_l_Workspace_0_ServerTimeNow_1 = l_Workspace_0:GetServerTimeNow();
        if l_l_Workspace_0_ServerTimeNow_1 - v9 <= 1 then
            v8 = v8 + 1;
        else
            v8 = 0;
        end;
        v9 = l_l_Workspace_0_ServerTimeNow_1;
        local v25 = math.min(v8 * 0.0125 + 0.8, 2);
        local v26 = script.CollectSound:Clone();
        v26.Parent = v14;
        v26.PlaybackSpeed = v25;
        v26:Play();
        local v27 = nil;
        v27 = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 95 ]]
            -- upvalues: l_Workspace_0 (ref), l_l_Workspace_0_ServerTimeNow_0 (copy), v14 (copy), v16 (copy), v27 (ref), l_Size_0 (copy), v18 (copy), l_l_Position_0_0 (copy), l_Rotation_0 (copy)
            local v28 = (l_Workspace_0:GetServerTimeNow() - l_l_Workspace_0_ServerTimeNow_0) / 0.5;
            if v28 >= 1 or not v14.Parent or not v16.Parent then
                if v27 then
                    v27:Disconnect();
                end;
                v14:Destroy();
                return;
            elseif v28 < 0.4 then
                local v29 = v28 / 0.4;
                local v30 = v29 == 0 and 0 or v29 == 1 and 1 or math.pow(2, -10 * v29) * math.sin((v29 * 10 - 0.75) * 2.0943951023931953) + 1;
                v14.Size = l_Size_0:Lerp(v18, v30);
                v14.CFrame = CFrame.new(l_l_Position_0_0) * CFrame.Angles(math.rad(l_Rotation_0.X), math.rad(l_Rotation_0.Y), (math.rad(l_Rotation_0.Z)));
                return;
            elseif v28 < 0.6 then
                v14.Size = v18;
                v14.CFrame = CFrame.new(l_l_Position_0_0) * CFrame.Angles(math.rad(l_Rotation_0.X), math.rad(l_Rotation_0.Y), (math.rad(l_Rotation_0.Z)));
                return;
            else
                local v31 = (v28 - 0.6) / 0.4;
                local v32 = 2.70158 * v31 * v31 * v31 - 1.70158 * v31 * v31;
                v14.Size = v18:Lerp(Vector3.new(0, 0, 0, 0), v32);
                local v33 = l_l_Position_0_0:Lerp(v16.Position, v31);
                v14.CFrame = CFrame.new(v33) * CFrame.Angles(math.rad(l_Rotation_0.X), math.rad(l_Rotation_0.Y), (math.rad(l_Rotation_0.Z)));
                return;
            end;
        end);
        return;
    end;
end;
l_Events_0.ClientListen("PetalCollected", function(v35) --[[ Line: 130 ]]
    -- upvalues: v7 (copy), v34 (copy)
    local v36 = v7[v35];
    if v36 then
        if v36.Connection then
            v36.Connection:Disconnect();
        end;
        if v36.Part then
            v34(v36.Part);
        end;
        v7[v35] = nil;
    end;
end);
v0.Run = function(v37) --[[ Line: 149 ]] --[[ Name: Run ]]
    -- upvalues: v5 (copy), l_Workspace_0 (copy), v7 (copy), l_RunService_0 (copy)
    local l_StartPos_0 = v37.StartPos;
    local l_GoalPos_0 = v37.GoalPos;
    local v40 = v37.Duration or 2;
    local l_Color_0 = v37.Color;
    local l_ID_0 = v37.ID;
    local v43 = v5[l_Color_0];
    local l_Color_1 = v43.Color;
    local l_PetalPart_0 = script:FindFirstChild("PetalPart");
    if not l_PetalPart_0 then
        warn("PluckedPetal: Missing 'PetalPart'");
        return;
    else
        local v46 = l_PetalPart_0:Clone();
        v46.Color = l_Color_1;
        v46.CFrame = CFrame.new(l_StartPos_0);
        v46.Anchored = true;
        v46.CanCollide = false;
        if v43.Sparkles then
            script.Sparkles:Clone().Parent = v46;
        end;
        v46.Parent = l_Workspace_0:WaitForChild("Particles");
        v46.SpawnSound:Play();
        local v47 = l_GoalPos_0 + Vector3.new(0, 25, 0, 0);
        local v48 = l_GoalPos_0 - Vector3.new(0, 2, 0, 0);
        local l_Unit_0 = (v47 - l_StartPos_0).Unit;
        local v50 = CFrame.lookAt(Vector3.new(0, 0, 0, 0), l_Unit_0);
        local v51 = 0;
        local v52 = nil;
        local v53 = math.random() * 3.141592653589793 * 2;
        local function v64(v54) --[[ Line: 193 ]] --[[ Name: onRenderStepped ]]
            -- upvalues: v51 (ref), v40 (copy), v52 (ref), v46 (copy), l_ID_0 (copy), v7 (ref), l_StartPos_0 (copy), v47 (copy), v50 (copy), v48 (copy), v53 (copy)
            v51 = v51 + v54;
            local v55 = math.clamp(v51 / v40, 0, 1);
            if v55 >= 1 then
                v52:Disconnect();
                v46:Destroy();
                if l_ID_0 then
                    v7[l_ID_0] = nil;
                end;
                return;
            else
                local v56 = nil;
                local v57 = nil;
                if v55 < 0.15 then
                    local v58 = v55 / 0.15;
                    v58 = 1 - (1 - v58) * (1 - v58);
                    v56 = l_StartPos_0:Lerp(v47, v58);
                    v57 = v50;
                else
                    local v59 = (v55 - 0.15) / 0.85;
                    v56 = v47:Lerp(v48, v59);
                    local v60 = v51 * 2;
                    local v61 = math.sin(v51 * 5 + v53) * 0.5;
                    local v62 = CFrame.Angles(v61, v60, v61 * 0.5);
                    local v63 = math.clamp(v59 * 3, 0, 1);
                    v57 = v50:Lerp(v62, v63);
                end;
                v46.CFrame = CFrame.new(v56) * v57;
                return;
            end;
        end;
        v52 = l_RunService_0.RenderStepped:Connect(v64);
        if l_ID_0 then
            v7[l_ID_0] = {
                Connection = v52, 
                Part = v46
            };
        end;
        return;
    end;
end;
return v0.Run;
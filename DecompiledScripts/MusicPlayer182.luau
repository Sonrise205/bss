local v0 = {};
local v1 = {};
local v2 = {};
local v3 = false;
local v4 = {};
if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
    script.Wax.Sound.Volume = 0;
    script.Wax.BaseVolume.Value = 0;
end;
local v5 = require(game.ReplicatedStorage.ClientStatCache);
local v6 = v5:Get();
while v6 == nil do
    v6 = v5:Get();
    wait();
end;
local v7 = 0;
local v8 = 0;
local v9 = 1;
local v10 = false;
local v11 = nil;
local v12 = false;
v0.SetClientOverrideSong = function(v13) --[[ Line: 44 ]] --[[ Name: SetClientOverrideSong ]]
    -- upvalues: v11 (ref), v0 (copy)
    v11 = v13;
    v0.ForceUpdate();
end;
v0.AddEventListeners = function() --[[ Line: 59 ]] --[[ Name: AddEventListeners ]]
    -- upvalues: v0 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("ClientMusicEvent", function(v14) --[[ Line: 63 ]]
        -- upvalues: v0 (ref)
        v0.SetClientOverrideSong(v14);
    end);
end;
v0.AddSoundDampener = function(v15, v16, v17) --[[ Line: 69 ]] --[[ Name: AddSoundDampener ]]
    -- upvalues: v4 (ref)
    local v18 = {
        Part = v15, 
        Radius = v16, 
        Power = v17 or 0.5, 
        Rad2 = v16 * v16, 
        InvRad = 1 / v16
    };
    table.insert(v4, v18);
    return v18;
end;
v0.UpdateSoundDampening = function() --[[ Line: 87 ]] --[[ Name: UpdateSoundDampening ]]
    -- upvalues: v4 (ref)
    if #v4 <= 0 then
        return 0;
    else
        local l_CurrentCamera_0 = game.Workspace.CurrentCamera;
        if not l_CurrentCamera_0 then
            return 0;
        else
            local l_Position_0 = l_CurrentCamera_0.CFrame.Position;
            local v21 = 0;
            local v22 = {};
            for _, v24 in ipairs(v4) do
                if v24.Part and v24.Part.Parent then
                    local v25 = v24.Part.Position - l_Position_0;
                    local v26 = v25:Dot(v25);
                    if v26 <= v24.Rad2 then
                        v21 = math.max((1 - math.sqrt(v26) * v24.InvRad) * v24.Power, v21);
                    end;
                    table.insert(v22, v24);
                end;
            end;
            v4 = v22;
            return v21;
        end;
    end;
end;
v0.SetMute = function(v27) --[[ Line: 141 ]] --[[ Name: SetMute ]]
    -- upvalues: v3 (ref)
    v3 = v27;
end;
v0.GetMuted = function() --[[ Line: 157 ]] --[[ Name: GetMuted ]]
    -- upvalues: v3 (ref)
    local v28 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v29 = false;
    if v28.Settings ~= nil then
        v29 = v28.Settings.MusicMuted == true;
    end;
    v3 = v29;
    return v3;
end;
for _, v31 in ipairs(script:GetChildren()) do
    local v32 = {};
    local v33 = nil;
    local v34 = nil;
    if v31:FindFirstChild("Zones") then
        local v35 = 1e999;
        local v36 = 1e999;
        local v37 = 1e999;
        local v38 = -1e999;
        local v39 = -1e999;
        local v40 = -1e999;
        for _, v42 in ipairs(v31.Zones:GetChildren()) do
            local l_Position_1 = v42.Position;
            local v44 = v42.Size * Vector3.new(0.5, 0.5, 0.5, 0);
            local v45 = l_Position_1 - v44;
            local v46 = l_Position_1 + v44;
            if v45.X < v35 then
                v35 = v45.X;
            end;
            if v45.Y < v36 then
                v36 = v45.Y;
            end;
            if v45.Z < v37 then
                v37 = v45.Z;
            end;
            if v38 < v46.X then
                v38 = v46.X;
            end;
            if v39 < v46.Y then
                v39 = v46.Y;
            end;
            if v40 < v46.Z then
                v40 = v46.Z;
            end;
            table.insert(v32, {
                v45, 
                v46
            });
        end;
        v33 = Vector3.new(v35, v36, v37);
        v34 = Vector3.new(v38, v39, v40);
    end;
    local v47 = v31:FindFirstChild("Event") ~= nil;
    local v48 = v31:FindFirstChild("Silent") ~= nil;
    local v49 = {
        Name = v31.Name, 
        Sound = v31.Sound, 
        Volume = v31:FindFirstChild("BaseVolume").Value, 
        Zones = v32, 
        BoundingZoneMin = v33, 
        BoundingZoneMax = v34, 
        StopTime = nil, 
        StartTime = nil, 
        NoFadeIn = true, 
        Action = "Stopped", 
        LastAction = "Stopped", 
        Activated = nil, 
        AbruptStart = nil, 
        AbruptEnd = nil, 
        ImmediateStart = nil, 
        ImmediateEnd = nil, 
        Silent = v48, 
        Event = v47, 
        Priority = 1
    };
    v49.Sound.Playing = false;
    v49.Sound.Volume = 0;
    if v31:FindFirstChild("Priority") then
        v49.Priority = v31.Priority.Value;
    end;
    if v31:FindFirstChild("AbruptStart") then
        v49.AbruptStart = v31.AbruptStart.Value;
    end;
    if v31:FindFirstChild("AbruptEnd") then
        v49.AbruptEnd = v31.AbruptEnd.Value;
    end;
    if v31:FindFirstChild("ImmediateStart") then
        v49.ImmediateStart = v31.ImmediateStart.Value;
    end;
    if v31:FindFirstChild("ImmediateEnd") then
        v49.ImmediateEnd = v31.ImmediateEnd.Value;
    end;
    if v31:FindFirstChild("PlayOnce") then
        v49.PlayOnce = v31.PlayOnce.Value;
    end;
    table.insert(v1, v49);
    v2[v49.Name] = v49;
end;
local l_Players_0 = game:GetService("Players");
local function v66() --[[ Line: 253 ]] --[[ Name: checkZone ]]
    -- upvalues: l_Players_0 (copy), v1 (copy), v10 (ref)
    local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
    if not l_LocalPlayer_0 then
        return nil;
    else
        local l_Character_0 = l_LocalPlayer_0.Character;
        if not l_Character_0 then
            return nil;
        elseif not l_Character_0.PrimaryPart then
            return nil;
        else
            local l_l_Character_0_PrimaryPartCFrame_0 = l_Character_0:GetPrimaryPartCFrame();
            if not l_l_Character_0_PrimaryPartCFrame_0 then
                return nil;
            else
                l_l_Character_0_PrimaryPartCFrame_0 = l_l_Character_0_PrimaryPartCFrame_0.p;
                local l_X_0 = l_l_Character_0_PrimaryPartCFrame_0.X;
                local l_Y_0 = l_l_Character_0_PrimaryPartCFrame_0.Y;
                local l_Z_0 = l_l_Character_0_PrimaryPartCFrame_0.Z;
                local v57 = nil;
                local v58 = 0;
                for _, v60 in pairs(v1) do
                    local v61 = false;
                    if v60.Silent then
                        v61 = v10;
                    elseif v60.Event then
                        v61 = game.Workspace.EventSong.Value == v60.Name;
                    else
                        local l_BoundingZoneMin_0 = v60.BoundingZoneMin;
                        local l_BoundingZoneMax_0 = v60.BoundingZoneMax;
                        if l_BoundingZoneMin_0.X <= l_X_0 and l_BoundingZoneMin_0.Y <= l_Y_0 and l_BoundingZoneMin_0.Z <= l_Z_0 and l_X_0 <= l_BoundingZoneMax_0.X and l_Y_0 <= l_BoundingZoneMax_0.Y and l_Z_0 < l_BoundingZoneMax_0.Z then
                            for _, v65 in ipairs(v60.Zones) do
                                if v65[1].X < l_X_0 and v65[1].Y < l_Y_0 and v65[1].Z < l_Z_0 and l_X_0 < v65[2].X and l_Y_0 < v65[2].Y and l_Z_0 < v65[2].Z then
                                    v61 = true;
                                    break;
                                end;
                            end;
                        end;
                    end;
                    if v61 and v58 < v60.Priority then
                        v57 = v60;
                        v58 = v60.Priority;
                    end;
                end;
                return v57;
            end;
        end;
    end;
end;
local v67 = nil;
local function _() --[[ Line: 362 ]] --[[ Name: selectSong ]]
    -- upvalues: v11 (ref), v2 (copy), v67 (ref), v66 (copy)
    local v68 = nil;
    if v11 then
        v68 = v2[v11];
        if v68 == v67 then
            v68 = nil;
        end;
    else
        v68 = v66();
    end;
    if v68 then
        if v67 then
            if v67.ImmediateEnd or v68.ImmediateStart then
                v67.Action = "Stopped";
            else
                v67.Action = "FadeOut";
                v67.FadeOutTime = v68.AbruptStart and 2 or 3;
            end;
        end;
        v68.Action = "Play";
        v67 = v68;
    end;
end;
local function v79(v70) --[[ Line: 413 ]] --[[ Name: updateSong ]]
    -- upvalues: v67 (ref), v3 (ref), v9 (ref)
    if v70.Action == "Stopped" then
        if v70.LastAction ~= "Stopped" then
            v70.Activated = false;
            v70.Sound:Stop();
        end;
    elseif v70.Action == "FadeOut" then
        if v70.LastAction ~= "FadeOut" then
            v70.StopTime = tick();
        end;
        if v70.Activated then
            local v71 = tick() - v70.StopTime;
            local v72 = v70.FadeOutTime or 3;
            if v67 and v67.AbruptStart then
                v72 = v72 * 0.5;
            end;
            if v72 < v71 then
                v71 = v72;
            end;
            local v73 = v71 / v72;
            if v70.NoFadeIn and v70.Activated and v73 >= 0.9999 then
                v70.Activated = false;
                v70.Sound:Stop();
            end;
            if v70.Activated then
                local v74 = nil;
                v74 = v3 and 0 or v70.Volume - v70.Volume * v73;
                v70.Sound.Volume = v74 * v9;
            end;
        end;
    elseif v70.Action == "Play" then
        if v70.LastAction ~= "Play" then
            v70.StartTime = tick();
            if v70.NoFadeIn and v70.Activated then
                v70.Sound:Stop();
            end;
        end;
        if v70.ImmediateStart then
            local v75 = (not not v70.Silent or v3) and 0 or v9;
            v70.Sound.Volume = v70.Volume * v75;
            if not v70.Activated then
                v70.Activated = true;
                v70.Sound:Play();
            end;
        else
            local v76 = tick() - v70.StartTime;
            if v70.Silent then
                v70.Sound.Volume = 0;
            elseif v76 < 1 then
                v70.Sound.Volume = 0;
            else
                v76 = v76 - 1;
                local v77 = 2;
                if v70.AbruptStart then
                    v77 = 0.01;
                end;
                if v77 < v76 then
                    v76 = v77;
                end;
                local v78 = v76 / v77;
                if v3 then
                    v78 = 0;
                end;
                if not v70.Activated then
                    if v78 >= 0.9999 then
                        v70.Activated = true;
                        v70.Sound:Play();
                        v70.Sound.Volume = v70.Volume * v9;
                    end;
                else
                    if not v70.Sound.IsPlaying and v78 > 0.001 then
                        v70.Sound:Play();
                    end;
                    v70.Sound.Volume = v70.Volume * v78 * v9;
                end;
            end;
        end;
    end;
    v70.LastAction = v70.Action;
end;
v0.ForceUpdate = function() --[[ Line: 549 ]] --[[ Name: ForceUpdate ]]
    -- upvalues: v11 (ref), v2 (copy), v67 (ref), v66 (copy), v1 (copy), v79 (copy)
    local v80 = nil;
    if v11 then
        v80 = v2[v11];
        if v80 == v67 then
            v80 = nil;
        end;
    else
        v80 = v66();
    end;
    if v80 then
        if v67 then
            if v67.ImmediateEnd or v80.ImmediateStart then
                v67.Action = "Stopped";
            else
                v67.Action = "FadeOut";
                v67.FadeOutTime = v80.AbruptStart and 2 or 3;
            end;
        end;
        v80.Action = "Play";
        v67 = v80;
    end;
    for _, v82 in ipairs(v1) do
        v79(v82);
    end;
end;
v0.UpdateLoop = function() --[[ Line: 558 ]] --[[ Name: UpdateLoop ]]
    -- upvalues: v12 (ref), v11 (ref), v2 (copy), v67 (ref), v66 (copy), v7 (ref), v0 (copy), v8 (ref), v9 (ref), v1 (copy), v79 (copy)
    local v83 = 0;
    while true do
        if v12 or v83 % 10 == 0 then
            v12 = false;
            local v84 = nil;
            if v11 then
                v84 = v2[v11];
                if v84 == v67 then
                    v84 = nil;
                end;
            else
                v84 = v66();
            end;
            if v84 then
                if v67 then
                    if v67.ImmediateEnd or v84.ImmediateStart then
                        v67.Action = "Stopped";
                    else
                        v67.Action = "FadeOut";
                        v67.FadeOutTime = v84.AbruptStart and 2 or 3;
                    end;
                end;
                v84.Action = "Play";
                v67 = v84;
            end;
        end;
        if v83 % 3 == 0 then
            v7 = v0.UpdateSoundDampening();
            v8 = v8 + (v7 - v8) * 0.2;
            v9 = 1 - math.min(v8, 0.95);
        end;
        v83 = v83 + 1;
        for _, v86 in ipairs(v1) do
            v79(v86);
        end;
        wait(0.05);
    end;
end;
v0.SetSilence = function(v87) --[[ Line: 600 ]] --[[ Name: SetSilence ]]
    -- upvalues: v10 (ref)
    v10 = v87;
end;
return v0;
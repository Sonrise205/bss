local v0 = {};
local l_Value_0 = game.ReplicatedStorage.Config.TargetPracticeBeamDur.Value;
local v2 = l_Value_0 - 0.3;
local v3 = Color3.fromRGB(144, 119, 87);
local v4 = Color3.fromRGB(178, 80, 43);
local v5 = Color3.fromRGB(119, 85, 255);
local _ = Color3.fromRGB(126, 65, 218);
local v7 = Color3.fromRGB(100, 99, 92);
local v8 = Color3.fromRGB(252, 27, 7);
local v9 = Color3.fromRGB(90, 61, 255);
local v10 = nil;
local v11 = nil;
isOnDisk = function(v12, v13, v14, v15) --[[ Line: 38 ]] --[[ Name: isOnDisk ]]
    local l_Y_0 = v12.Y;
    if not v15 then
        v15 = 20;
    end;
    local v17 = l_Y_0 - v13.Y;
    if v17 < -5 or v15 < v17 then
        return false;
    else
        local v18 = v12.X - v13.X;
        local v19 = v12.Z - v13.Z;
        return v18 * v18 + v19 * v19 <= v14 * v14;
    end;
end;
getPlayerPosition = function(v20) --[[ Line: 56 ]] --[[ Name: getPlayerPosition ]]
    local l_Character_0 = v20.Character;
    if not l_Character_0 then
        return nil;
    else
        local l_PrimaryPart_0 = l_Character_0.PrimaryPart;
        if not l_PrimaryPart_0 then
            return nil;
        else
            return l_PrimaryPart_0.Position;
        end;
    end;
end;
local v23 = 0;
v0.UpdateBeams = function(v24) --[[ Line: 67 ]] --[[ Name: UpdateBeams ]]
    -- upvalues: v23 (ref), v10 (ref), v2 (copy), l_Value_0 (copy), v8 (copy), v11 (ref)
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    local v26 = false;
    local v27 = nil;
    local v28 = tick();
    if v28 - v23 > 0.1 then
        v27 = getPlayerPosition(l_LocalPlayer_0);
        if v27 then
            v26 = true;
            v23 = v28;
        end;
    end;
    local v29 = {};
    local v30 = 0;
    local v31 = 0;
    for _, v33 in pairs(v10) do
        v33.Age = v33.Age + v24;
        local v34 = 0.8 + 0.2 * math.random();
        if v33.Mine and v33.Disk and v33.Disk.Activated and not v33.HasShot and v33.Age >= v2 then
            v33.HasShot = true;
            if v33.FE and v33.FE.Alive then
                require(game.ReplicatedStorage.LocalFX).ClientRun("Precise Shot", {
                    Start = v33.FE.Pos, 
                    Goal = v33.Pos, 
                    SoundSpeed = v34 + v31 * 0.1429
                });
            end;
            v31 = v31 + 1;
        end;
        if v33.Age < l_Value_0 then
            if v26 and v33.Mine and v33.BeamPart.Parent ~= nil and not v33.IsPurple then
                if isOnDisk(v27, v33.Pos, 4.25, 20) then
                    v33.BeamPart.Color = v8;
                    v33.BeamPart.Transparency = 0;
                else
                    v33.BeamPart.Color = v33.BeamColor;
                    v33.BeamPart.Transparency = 0.1;
                end;
            end;
            v30 = v30 + 1;
            v29[v33.ID] = v33;
        end;
    end;
    if v30 > 0 then
        v10 = v29;
        return;
    else
        v11:Disconnect();
        v11 = nil;
        v10 = nil;
        return;
    end;
end;
v0.InitBeams = function() --[[ Line: 159 ]] --[[ Name: InitBeams ]]
    -- upvalues: v10 (ref), v11 (ref), v0 (copy)
    if v10 then
        return;
    else
        v10 = {};
        v11 = game:GetService("RunService").RenderStepped:Connect(v0.UpdateBeams);
        return;
    end;
end;
v0.MakeTarget = function(_) --[[ Line: 170 ]] --[[ Name: MakeTarget ]]

end;
v0.Make = function(v36) --[[ Line: 177 ]] --[[ Name: Make ]]
    -- upvalues: v0 (copy), v5 (copy), v3 (copy), v7 (copy), l_Value_0 (copy), v10 (ref)
    local l_LocalPlayer_1 = game:GetService("Players").LocalPlayer;
    v0.InitBeams();
    local v38 = {
        ID = v36.ID, 
        UID = v36.UID, 
        Age = 0, 
        Pos = v36.Pos, 
        Touched = false, 
        Player = v36.Player, 
        Dur = v36.Dur, 
        Mine = l_LocalPlayer_1 == v36.Player, 
        BeamColorInactive = nil, 
        BeamColor = nil
    };
    local l_FEID_0 = v36.FEID;
    local v40 = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(l_FEID_0);
    if not v40 or not v40.Alive then
        return;
    else
        v38.FE = v40;
        if v38.Mine then
            if v36.Mark then
                v38.BeamColorInactive = v5;
                v38.BeamColor = v5;
            else
                v38.BeamColorInactive = v3;
                v38.BeamColor = v3;
            end;
        else
            v38.BeamColorInactive = v7;
            v38.BeamColor = v7;
        end;
        local v41 = require(game.ReplicatedStorage.ParticleTools);
        local v42 = v41:MakeBeam(v40.Pos, v36.Pos, v38.BeamColorInactive, l_Value_0, nil, 0.25);
        v42.Transparency = 0.1;
        v38.BeamPart = v42;
        local v43 = v41.MakeCrosshairDisk(v38.Pos, 4.25, l_Value_0);
        v38.Disk = v43;
        v43.Part.Color = v38.BeamColorInactive;
        v10[v38.ID] = v38;
        return;
    end;
end;
v0.Touch = function(v44) --[[ Line: 263 ]] --[[ Name: Touch ]]
    -- upvalues: v10 (ref), v4 (copy)
    if not v10 then
        return;
    else
        local v45 = v10[v44.ID];
        if not v45 then
            return;
        elseif not v45.Mine then
            return;
        else
            if v45.Disk then
                v45.Disk.Activated = true;
                if not v45.IsPurple then
                    v45.Disk.Part.Color = Color3.fromRGB(17, 134, 19);
                    v45.BeamColor = v4;
                    v45.BeamPart.Color = v45.BeamColor;
                end;
                v45.Disk.RotationTween:Pause();
            end;
            return;
        end;
    end;
end;
v0.TurnPurple = function(v46) --[[ Line: 291 ]] --[[ Name: TurnPurple ]]
    -- upvalues: v10 (ref), v9 (copy)
    if not v10 then
        return;
    else
        local v47 = v10[v46.ID];
        if not v47 then
            return;
        elseif not v47.Mine then
            return;
        else
            v47.IsPurple = true;
            if v47.Disk then
                v47.Disk.Part.Color = v9;
            end;
            if v47.BeamPart then
                v47.BeamPart.Color = v9;
                v47.BeamPart.Transparency = 0;
            end;
            v47.BeamColor = v9;
            return;
        end;
    end;
end;
v0.Run = function(v48) --[[ Line: 324 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy)
    local v49 = v0[v48.Action];
    if not v49 then
        return nil;
    else
        return v49(v48);
    end;
end;
return v0;
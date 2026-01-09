local v0 = {};
v0.__index = v0;
local v1 = false;
local v2 = {};
local v3 = 0;
local v4 = 0;
local v5 = nil;
local v6 = false;
local v7 = 0.01098901098901099;
local v8 = Color3.fromRGB(255, 255, 255);
local v9 = {};
v0.ClientInit = function() --[[ Line: 45 ]] --[[ Name: ClientInit ]]
    -- upvalues: v1 (ref), v6 (ref), v7 (ref), v5 (ref), v2 (copy), v0 (copy)
    if v1 then
        return;
    else
        v1 = true;
        v6 = true;
        v7 = 0.011111111111111112;
        local l_ServerTime_0 = workspace:WaitForChild("ServerTime");
        v5 = function() --[[ Line: 56 ]]
            -- upvalues: l_ServerTime_0 (copy)
            return l_ServerTime_0.Value;
        end;
        local v11 = require(game.ReplicatedStorage.Events);
        v11.ClientListen("FlyingEntityMove", function(v12, v13, v14) --[[ Line: 62 ]]
            -- upvalues: v2 (ref)
            local v15 = v2[v12];
            if not v15 then
                return;
            else
                v15:MoveTo(v13, v14);
                return;
            end;
        end);
        v11.ClientListen("FlyingEntityMoveToPart", function(v16, v17, v18, v19, v20, v21, v22, v23) --[[ Line: 69 ]]
            -- upvalues: v2 (ref)
            local v24 = v2[v16];
            if not v24 then
                return;
            else
                v24:MoveToPart(v17, v18, v20, v19, v21, v22, v23);
                return;
            end;
        end);
        v11.ClientListen("FlyingEntityCreate", function(v25, v26, v27, v28) --[[ Line: 76 ]]
            -- upvalues: v0 (ref)
            v0.new(v25, v26, v27, v28);
        end);
        v11.ClientListen("FlyingEntityDestroy", function(v29) --[[ Line: 81 ]]
            -- upvalues: v2 (ref)
            local v30 = v2[v29];
            if not v30 then
                return;
            else
                v30:Destroy();
                return;
            end;
        end);
        v11.ClientListen("FlyingEntitySetFacingDir", function(v31, v32) --[[ Line: 88 ]]
            -- upvalues: v2 (ref)
            local v33 = v2[v31];
            if not v33 then
                return;
            else
                v33:SetFacingDir(v32);
                return;
            end;
        end);
        v11.ClientListen("FlyingEntitySetFacingPart", function(v34, v35) --[[ Line: 94 ]]
            -- upvalues: v2 (ref)
            local v36 = v2[v34];
            if not v36 then
                return;
            else
                v36:SetFacingPart(v35);
                return;
            end;
        end);
        v11.ClientListen("FlyingEntitySetMovespeed", function(v37, v38, v39) --[[ Line: 100 ]]
            -- upvalues: v2 (ref)
            local v40 = v2[v37];
            if not v40 then
                return;
            else
                v40:SetMovespeed(v38, false, v39);
                return;
            end;
        end);
        v11.ClientListen("FlyingEntityPlaySound", function(v41, v42, v43, v44) --[[ Line: 107 ]]
            -- upvalues: v2 (ref)
            local v45 = v2[v41];
            if not v45 then
                return;
            else
                v45:PlaySound(v42, v43, v44);
                return;
            end;
        end);
        local l_RunService_0 = game:GetService("RunService");
        l_RunService_0.RenderStepped:Connect(function(v47) --[[ Line: 132 ]]
            -- upvalues: v0 (ref)
            v0.UpdateEntities(v47);
        end);
        local v48 = 0;
        l_RunService_0.Stepped:Connect(function(_, v50) --[[ Line: 139 ]]
            -- upvalues: v48 (ref), v0 (ref)
            v48 = v48 + v50;
            if v48 > 0.03333333333333333 then
                v48 = 0;
                v0.ResolveCollisionsOfType("Mechsquito", true);
            end;
        end);
        return;
    end;
end;
v0.ServerInit = function() --[[ Line: 150 ]] --[[ Name: ServerInit ]]
    -- upvalues: v1 (ref), v6 (ref), v7 (ref), v5 (ref), v0 (copy)
    if v1 then
        return;
    else
        v1 = true;
        v6 = false;
        v7 = 0.008333333333333333;
        v5 = function() --[[ Line: 159 ]]
            return time();
        end;
        game:GetService("RunService").Stepped:Connect(function(_, v52) --[[ Line: 164 ]]
            -- upvalues: v0 (ref)
            v0.UpdateEntities(v52);
        end);
        return;
    end;
end;
local v53 = {
    Mechsquito = require(game.ReplicatedStorage.LocalAnimation.LocalMechsquitos).Add, 
    Cogmower = require(game.ReplicatedStorage.LocalAnimation.LocalCogmowers).Add, 
    Cogturret = require(game.ReplicatedStorage.LocalAnimation.LocalCogturrets).Add, 
    MegaMechsquito = require(game.ReplicatedStorage.LocalAnimation.LocalMegaMechsquitos).Add, 
    KickedCoconut = require(game.ReplicatedStorage.LocalAnimation.KickedCoconut).Add, 
    Bee = require(game.ReplicatedStorage.LocalAnimation.LocalBees).Add
};
v0.new = function(v54, v55, v56, v57) --[[ Line: 187 ]] --[[ Name: new ]]
    -- upvalues: v2 (copy), v4 (ref), v0 (copy), v5 (ref), v8 (copy), v6 (ref), v3 (ref), v9 (copy), v53 (copy)
    if v2[v54] then
        return v2[v54];
    else
        v4 = v4 + 1;
        if not v54 then
            v54 = v4;
        end;
        local v58 = {
            ID = v54, 
            Alive = true, 
            Facing = v56 or Vector3.new(1, 0, 0, 0), 
            Part = script.FlyingEntity:Clone(), 
            Moving = false, 
            Pos = v55 or Vector3.new(), 
            PosLast = nil, 
            PosNext = nil, 
            LookDir = Vector3.new(1, 0, 0, 0), 
            MoveDir = Vector3.new(1, 0, 0, 0), 
            MovementMessenger = nil, 
            PosTimeLast = 0, 
            PosTimeNext = 0, 
            MoveDur = 0, 
            MoveDurGoal = 0, 
            InvMoveDur = 0, 
            Movespeed = 40, 
            UsingMovespeed = nil, 
            DestPart = nil, 
            DestOffset = nil, 
            DestDist = nil, 
            DestPosLast = Vector3.new(1e999, 1e999, 1e999, 0), 
            MatchGroundY = nil, 
            UseDamping = nil
        };
        local v59 = nil;
        if v57 then
            v58.Movespeed = v57.Movespeed or v58.Movespeed;
            v59 = v57.TypeName;
            if v59 == "Bee" then
                v58.UseDamping = true;
            end;
        end;
        if v58.Movespeed > 1.0E-6 then
            v58.InvMovespeed = 1 / v58.Movespeed;
        else
            v58.InvMovespeed = 99999999999;
        end;
        setmetatable(v58, v0);
        v58.PosTimeLast = v5();
        v58.PosTimeNext = v58.PosTimeLast;
        v58.PosLast = v58.Pos;
        v58.PosNext = v58.Pos;
        v58.Part.Position = v58.Pos;
        local _ = v54 * 234234239891;
        local _ = v8;
        if not v6 then
            v58.Part.Transparency = 1;
            v58.Part.Parent = game.ServerStorage.FlyingEntityParts;
        else
            v58.Part.Transparency = 1;
            if v59 == "Bee" then
                v58.Part.Parent = game.ReplicatedStorage.FlyingEntityParts;
            else
                v58.Part.Parent = workspace.FlyingEntities;
            end;
        end;
        v2[v54] = v58;
        v3 = v3 + 1;
        if v59 then
            v58.TypeName = v59;
            local v62 = v9[v59];
            if not v62 then
                v62 = {};
                v9[v59] = v62;
            end;
            v62[v58] = true;
        end;
        if v6 and v59 then
            local v63 = v53[v59];
            if v63 then
                v63(v58, v57);
            end;
        end;
        return v58;
    end;
end;
v0.GetPos = function(v64) --[[ Line: 324 ]] --[[ Name: GetPos ]]
    return v64.Pos;
end;
v0.ClearMoveToPartRefs = function(v65) --[[ Line: 329 ]] --[[ Name: ClearMoveToPartRefs ]]
    if v65.DestPart then
        v65.DestPart = nil;
        v65.DestOffset = nil;
        v65.DestDist = nil;
        v65.DestPosLast = Vector3.new(1e999, 1e999, 1e999, 0);
        v65.PlayerMatchGroundY = nil;
        v65.ServerPosLast = nil;
        v65.ServerDir = nil;
        v65.IgnoreDamping = nil;
        v65.MatchGroundY = nil;
        if v65.IsDamping then
            v65.IsDamping = nil;
            v65.PosDampingStart = nil;
            v65.UndampedTravelPercent = nil;
            v65.InvUndampedTravelPercent = nil;
            v65.InvDampedTravelPercent = nil;
        end;
    end;
end;
v0.SetPos = function(v66, v67, v68) --[[ Line: 355 ]] --[[ Name: SetPos ]]
    v66.Moving = false;
    v66.Pos = v67 or v66.Pos;
    v66.PosLast = v67;
    v66.PosNext = v67;
    v66.PosTimeNext = v68;
    v66.PosTimeLast = v68;
    v66.MoveDur = 0;
    v66.MoveDurGoal = 0;
    v66.InvMoveDurGoal = 0;
    if v66.Part then
        v66.Part.Position = v66.Pos;
    end;
    v66.UsingMovespeed = nil;
    v66:ClearMoveToPartRefs();
end;
v0.AdjustPos = function(v69, v70, v71) --[[ Line: 376 ]] --[[ Name: AdjustPos ]]
    -- upvalues: v5 (ref)
    local l_PosNext_0 = v69.PosNext;
    local l_Moving_0 = v69.Moving;
    local l_MovementMessenger_0 = v69.MovementMessenger;
    v69:SetPos(v70, v5());
    if not l_Moving_0 then
        return;
    else
        v69:MoveTo(l_PosNext_0, nil, l_MovementMessenger_0, nil, v71);
        return;
    end;
end;
v0.MoveTo = function(v75, v76, v77, v78, _) --[[ Line: 397 ]] --[[ Name: MoveTo ]]
    -- upvalues: v5 (ref)
    v75:ClearMoveToPartRefs();
    if v76 == nil then
        return;
    else
        if not v77 and v75.Movespeed then
            local l_Magnitude_0 = (v76 - v75.Pos).Magnitude;
            if l_Magnitude_0 ~= l_Magnitude_0 then
                l_Magnitude_0 = 0;
            end;
            local l_Movespeed_0 = v75.Movespeed;
            if v78 and v78.MovespeedMultiplier then
                l_Movespeed_0 = l_Movespeed_0 * v78.MovespeedMultiplier;
            end;
            local v82 = l_Magnitude_0 / l_Movespeed_0;
            v77 = v5() + v82;
            v75.UsingMovespeed = true;
        else
            v75.UsingMovespeed = nil;
        end;
        if v75.MovementMessenger and v75.MovementMessenger ~= v78 then
            v75.MovementMessenger.State = "Canceled";
        end;
        v75.MovementMessenger = nil;
        local v83 = v5();
        if v77 <= v83 then
            v75:SetPos(v76, v83);
            return {
                State = "Arrived"
            };
        else
            v75.Moving = true;
            v75.PosLast = v75.Pos;
            v75.PosTimeLast = v83;
            v75.PosNext = v76;
            v75.PosTimeNext = v77;
            if not v76:FuzzyEq(v75.PosLast) then
                local l_Unit_0 = (v76 - v75.PosLast).Unit;
                v75.LookDir = l_Unit_0;
                v75.MoveDir = l_Unit_0;
            end;
            v75.MoveDur = 0;
            v75.MoveDurGoal = v75.PosTimeNext - v75.PosTimeLast;
            if v75.MoveDurGoal <= 1.0E-5 then
                v75.MoveDurGoal = 1.0E-5;
            end;
            v75.InvMoveDurGoal = 1 / v75.MoveDurGoal;
            v75.MovementMessenger = v78 or {
                State = "Moving"
            };
            return v75.MovementMessenger;
        end;
    end;
end;
v0.MoveToPart = function(v85, v86, v87, v88, v89, v90, _, v92, v93, _) --[[ Line: 482 ]] --[[ Name: MoveToPart ]]
    -- upvalues: v5 (ref)
    if v85.MovementMessenger and v85.MovementMessenger ~= v93 then
        v85.MovementMessenger.State = "Canceled";
    end;
    if v85.IsDamping then
        v85.IsDamping = nil;
        v85.PosDampingStart = nil;
        v85.UndampedTravelPercent = nil;
        v85.InvUndampedTravelPercent = nil;
        v85.InvDampedTravelPercent = nil;
    end;
    v85.IgnoreDamping = v90;
    local v95 = v5();
    v85.PosLast = v85.Pos;
    v85.PosNext = nil;
    v85.PosTimeLast = v95;
    v85.DestPart = v86;
    v85.DestOffset = v87;
    if v89 then
        v85.DestDist = v89;
        v85.DestDist2 = v89 * v89;
    else
        v85.DestDist = 1;
        v85.DestDist2 = 1;
    end;
    v85.MatchGroundY = v88;
    v85.ServerPosLast = v92 or v85.Pos;
    v85.DestPosLast = Vector3.new(1e999, 1e999, 1e999, 0);
    v85.MoveDur = 0;
    v85.Moving = true;
    v85.MovementMessenger = v93 or {
        State = "Moving"
    };
    return v85.MovementMessenger;
end;
v0.Destroy = function(v96) --[[ Line: 539 ]] --[[ Name: Destroy ]]
    -- upvalues: v2 (copy), v3 (ref), v9 (copy)
    if not v96.Alive then
        return;
    else
        v2[v96.ID] = nil;
        v3 = v3 - 1;
        v96.Alive = nil;
        v96.Pos = nil;
        v96.Facing = nil;
        if v96.Part then
            v96.Part:Destroy();
            v96.Part = nil;
        end;
        if v96.TypeName then
            v9[v96.TypeName][v96] = nil;
        end;
        return;
    end;
end;
v0.IsActive = function(v97) --[[ Line: 563 ]] --[[ Name: IsActive ]]
    return v97.Alive;
end;
v0.CancelMovement = function(v98, v99) --[[ Line: 567 ]] --[[ Name: CancelMovement ]]
    v98:SetPos(v99 or v98.Pos);
    if v98.MovementMessenger then
        v98.MovementMessenger.State = "Canceled";
        v98.MovementMessenger = nil;
    end;
end;
v0.GetCFrame = function(v100) --[[ Line: 575 ]] --[[ Name: GetCFrame ]]
    if not v100.Facing then
        return CFrame.new(v100.Pos);
    else
        return CFrame.new(v100.Pos);
    end;
end;
v0.SetFacingDir = function(v101, v102) --[[ Line: 583 ]] --[[ Name: SetFacingDir ]]
    v101.Facing = v102;
end;
v0.SetFacingPart = function(v103, v104) --[[ Line: 587 ]] --[[ Name: SetFacingPart ]]
    v103.FacingPart = v104;
end;
v0.UpdateMovementInterpolation = function(v105, v106, _) --[[ Line: 592 ]] --[[ Name: UpdateMovementInterpolation ]]
    if not v105.Moving then
        return;
    elseif v105.MovementMessenger and v105.MovementMessenger.State == "Canceled" then
        v105:CancelMovement();
        return;
    elseif v105.DestPart and v105:UpdateMoveToPartDest(v106) then
        v105.Part.Position = v105.Pos;
        return;
    else
        v105.MoveDur = v105.MoveDur + v106;
        if v105.MoveDur >= v105.MoveDurGoal then
            if v105.MovementMessenger then
                v105.MovementMessenger.State = "Arrived";
            end;
            v105:SetPos(v105.PosNext, v105.PosTimeNext);
            return;
        else
            local v108 = math.clamp(v105.MoveDur * v105.InvMoveDurGoal, 0, 1);
            if v105.IsDamping then
                local l_PosLast_0 = v105.PosLast;
                if v108 < v105.UndampedTravelPercent then
                    l_PosLast_0 = l_PosLast_0:Lerp(v105.PosDampingStart, v108 * v105.InvUndampedTravelPercent);
                else
                    local v110 = 1 - (v108 - v105.UndampedTravelPercent) * v105.InvDampedTravelPercent;
                    v110 = math.clamp(1 - v110 * v110, 0, 1);
                    l_PosLast_0 = v105.PosDampingStart:Lerp(v105.PosNext, v110);
                end;
                v105.Pos = l_PosLast_0;
            else
                v105.Pos = v105.PosLast:Lerp(v105.PosNext or v105.PosLast, v108);
            end;
            v105.Part.Position = v105.Pos;
            return;
        end;
    end;
end;
v0.SetMovespeed = function(v111, v112, v113, v114) --[[ Line: 664 ]] --[[ Name: SetMovespeed ]]
    if v112 == v111.Movespeed then
        return false;
    else
        v111.Movespeed = v112;
        if v112 > 1.0E-6 then
            v111.InvMovespeed = 1 / v112;
        else
            v111.InvMovespeed = 99999999999;
        end;
        if v111.UsingMovespeed then
            v111:MoveTo(v111.PosNext or v111.Pos, nil, v111.MovementMessenger, v113);
        end;
        if v111.DestPart then
            v111.DestPosLast = Vector3.new(1e999, 1e999, 1e999, 0);
            v111.ServerPosLast = v114;
            v111.PosNext = nil;
        end;
        return true;
    end;
end;
v0.UpdateMoveToPartDest = function(v115) --[[ Line: 698 ]] --[[ Name: UpdateMoveToPartDest ]]
    -- upvalues: v5 (ref)
    local l_Position_0 = v115.DestPart.Position;
    if v115.DestOffset then
        l_Position_0 = l_Position_0 + v115.DestOffset;
    end;
    if v115.MatchGroundY then
        local l_GroundY_0 = v115.DestPart:FindFirstChild("GroundY");
        if l_GroundY_0 then
            local v118 = if v115.DestOffset then v115.DestOffset.Y else 0;
            l_Position_0 = Vector3.new(l_Position_0.X, l_GroundY_0.Value + v118, l_Position_0.Z);
        end;
    end;
    if not l_Position_0:FuzzyEq(v115.DestPosLast, 0.25) then
        local v119 = nil;
        if v115.PosNext then
            local v120 = math.clamp(v115.MoveDur * v115.InvMoveDurGoal, 0, 1);
            if v115.IsDamping then
                if v120 < v115.UndampedTravelPercent then
                    v119 = v115.ServerPosLast:Lerp(v115.PosDampingStart, v120 * v115.InvUndampedTravelPercent);
                else
                    local v121 = 1 - (v120 - v115.UndampedTravelPercent) * v115.InvDampedTravelPercent;
                    v121 = math.clamp(1 - v121 * v121, 0, 1);
                    v119 = v115.PosDampingStart:Lerp(v115.PosNext, v121);
                end;
            else
                v119 = v115.ServerPosLast:Lerp(v115.PosNext, v120);
            end;
        else
            v119 = v115.ServerPosLast or v115.Pos;
        end;
        v115.DestPosLast = l_Position_0;
        local v122 = l_Position_0 - v119;
        local v123 = v122:Dot(v122);
        if v123 <= v115.DestDist2 then
            if v115.MovementMessenger then
                v115.MovementMessenger.State = "Arrived";
            end;
            v115:SetPos(v115.ServerPos, v5());
            return true;
        else
            local v124 = math.sqrt(v123);
            v115.ServerDir = v122 * (1 / v124);
            local v125 = l_Position_0 - v115.ServerDir * v115.DestDist;
            v115.ServerPosLast = v119;
            local v126 = v124 - v115.DestDist;
            local v127 = nil;
            if v115.UseDamping and not v115.IgnoreDamping and v115.Movespeed > 8.5 and v115.DestDist <= 10 then
                local v128 = 10 - v115.DestDist;
                local v129 = v128 * 0.1;
                local v130 = v115.Movespeed - 8.5;
                local v131 = (v115.Movespeed - v130 * v129 + v115.Movespeed) * 0.5;
                local v132 = (v126 - v128) * v115.InvMovespeed;
                v127 = v132 + v128 / v131;
                v115.IsDamping = true;
                v115.PosDampingStart = v125 - v115.ServerDir * v128;
                v115.UndampedTravelPercent = v132 / v127;
                if v115.UndampedTravelPercent > 1.0E-6 then
                    v115.InvUndampedTravelPercent = 1 / v115.UndampedTravelPercent;
                else
                    v115.InvUndampedTravelPercent = 1000000;
                end;
                local v133 = 1 - v115.UndampedTravelPercent;
                if v133 > 1.0E-6 then
                    v115.InvDampedTravelPercent = 1 / v133;
                else
                    v115.InvDampedTravelPercent = 1000000;
                end;
            else
                v127 = v126 * v115.InvMovespeed;
            end;
            v115.PosTimeLast = v5();
            v115.PosTimeNext = v115.PosTimeLast + v127;
            v115.MoveDurGoal = v127;
            if v115.MoveDurGoal < 1.0E-5 then
                v115.PosLast = v115.Pos;
                v115.PosNext = v115.Pos;
                v115.MoveDur = 1;
                v115.InvMoveDurGoal = 1;
            else
                v115.InvMoveDurGoal = 1 / v115.MoveDurGoal;
                local v134 = v125 - v115.Pos;
                local v135 = v134:Dot(v134);
                if v135 <= 1.0E-5 then
                    v115.MoveDir = v115.ServerDir;
                    v115.Facing = v115.ServerDir;
                else
                    v115.MoveDir = v134 / math.sqrt(v135);
                    v115.Facing = v115.MoveDir;
                end;
                v115.PosLast = v115.Pos;
                v115.MoveDur = 0;
                v115.PosNext = v125;
            end;
        end;
    end;
    return false;
end;
v0.PlaySound = function(v136, v137, v138, v139) --[[ Line: 944 ]] --[[ Name: PlaySound ]]
    local v140 = require(game.ReplicatedStorage.SoundTools);
    local l_Sound_0 = Instance.new("Sound");
    l_Sound_0.SoundId = v137;
    l_Sound_0.Volume = v138 or 0.5;
    l_Sound_0.PlaybackSpeed = v139 or 1;
    v140.Play(l_Sound_0, nil, nil, true, v136.Part);
end;
v0.GetEntities = function() --[[ Line: 960 ]] --[[ Name: GetEntities ]]
    -- upvalues: v2 (copy)
    return v2;
end;
v0.GetEntity = function(v142) --[[ Line: 965 ]] --[[ Name: GetEntity ]]
    -- upvalues: v2 (copy)
    return v2[v142];
end;
local v143 = 0;
v0.UpdateEntities = function(v144) --[[ Line: 973 ]] --[[ Name: UpdateEntities ]]
    -- upvalues: v143 (ref), v7 (ref), v3 (ref), v5 (ref), v2 (copy)
    v143 = v143 + v144;
    if v143 < v7 then
        return;
    else
        local l_v143_0 = v143;
        v143 = 0;
        if v3 <= 0 then
            return;
        else
            local v146 = v5();
            for _, v148 in pairs(v2) do
                v148:UpdateMovementInterpolation(l_v143_0, v146);
            end;
            return;
        end;
    end;
end;
local v149 = {};
v0.ResolveCollisionsOfType = function(v150, v151) --[[ Line: 1004 ]] --[[ Name: ResolveCollisionsOfType ]]
    -- upvalues: v9 (copy), v149 (copy)
    local v152 = v9[v150];
    if not v152 then
        return;
    else
        local v153 = (v149[v150] or 0) + 1;
        v149[v150] = v153;
        local v154 = {};
        local v155 = {};
        local v156 = {};
        local v157 = 0;
        local function v168(v158, v159) --[[ Line: 1028 ]] --[[ Name: resolveCollision ]]
            -- upvalues: v157 (ref), v155 (copy), v156 (copy)
            v157 = v157 + 1;
            local v160 = v158.Pos - v159.Pos;
            local v161 = v160:Dot(v160);
            if v161 ~= v161 then
                v161 = 0;
            end;
            if v161 >= 16 then
                return;
            else
                local v162 = math.sqrt(v161);
                if v162 <= 1.0E-5 then
                    v162 = 1.0E-5;
                end;
                local v163 = 1 / v162;
                local v164 = Vector3.new(v160.X * v163, v160.Y * v163, v160.Z * v163);
                local v165 = (4 - v162 + 0.05) * 0.5;
                local v166 = v155[v158];
                if not v166 then
                    v166 = Vector3.new(0, 0, 0, 0);
                    v155[v158] = v166;
                end;
                v155[v158] = v166 + v165 * v164;
                v156[v158] = (v156[v158] or 0) + 1;
                local v167 = v155[v159];
                if not v167 then
                    v167 = Vector3.new(0, 0, 0, 0);
                    v155[v159] = v167;
                end;
                v155[v159] = v167 - v165 * v164;
                v156[v159] = (v156[v159] or 0) + 1;
                return;
            end;
        end;
        local v169 = v153 % 5;
        for v170, _ in pairs(v152) do
            if v170.ID % 5 == v169 then
                for v172, _ in pairs(v152) do
                    if v170 ~= v172 then
                        local v174 = nil;
                        local v175 = nil;
                        if v170.ID > v172.ID then
                            v174 = v170;
                            v175 = v172;
                        else
                            v174 = v172;
                            v175 = v170;
                        end;
                        local v176 = v154[v174];
                        if not v176 then
                            v176 = {};
                            v154[v174] = v176;
                        end;
                        if not v176[v175] then
                            v176[v175] = true;
                            v168(v174, v175);
                        end;
                    end;
                end;
            end;
        end;
        for v177, v178 in pairs(v155) do
            v177:AdjustPos(v177.Pos + v178, v151);
        end;
        return;
    end;
end;
return v0;
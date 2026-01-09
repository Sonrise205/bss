local v0 = {};
local function _(v1, v2) --[[ Line: 7 ]] --[[ Name: rockAngle ]]
    local v3 = 11;
    if v2 ~= nil then
        v3 = v3 * v2;
    end;
    local v4 = math.floor(v1 * 9.090909090909092);
    return math.pow((v1 - v4 * 0.11) * 9.090909090909092, 0.5) * v3 * (1 - v4 % 2 * 2);
end;
local v33 = {
    Default = function(v6) --[[ Line: 42 ]]
        local l_Time_0 = v6.Time;
        local v8 = 0;
        local v9 = 0;
        local v10 = 11;
        local v11 = math.floor(l_Time_0 * 9.090909090909092);
        v6.Rotation = Vector3.new(v8, v9, math.pow((l_Time_0 - v11 * 0.11) * 9.090909090909092, 0.5) * v10 * (1 - v11 % 2 * 2));
    end, 
    Frozen = function(v12) --[[ Line: 49 ]]
        v12.Rotation = nil;
    end, 
    Gather = function(v13) --[[ Line: 56 ]]
        local l_Time_1 = v13.Time;
        local v15 = -50;
        local v16 = 0;
        local v17 = 11 * 2;
        local v18 = math.floor(l_Time_1 * 9.090909090909092);
        v13.Rotation = Vector3.new(v15, v16, math.pow((l_Time_1 - v18 * 0.11) * 9.090909090909092, 0.5) * v17 * (1 - v18 % 2 * 2));
    end, 
    Sleep = function(v19) --[[ Line: 61 ]]
        v19.Rotation = Vector3.new(90, 0, 0, 0);
    end, 
    Flip = function(v20) --[[ Line: 67 ]]
        v20.Rotation = Vector3.new(v20.Time * 1.5 * 360, 0, 0);
    end, 
    Hover = function(_) --[[ Line: 73 ]]

    end, 
    FireLasers = function(v22) --[[ Line: 77 ]]
        local l_Time_2 = v22.Time;
        local v24 = 0;
        local v25 = 0;
        local v26 = l_Time_2 * 2;
        local v27 = 11 * 3;
        local v28 = math.floor(v26 * 9.090909090909092);
        v22.Rotation = Vector3.new(v24, v25, math.pow((v26 - v28 * 0.11) * 9.090909090909092, 0.5) * v27 * (1 - v28 % 2 * 2));
    end, 
    FireRockets = function(v29) --[[ Line: 83 ]]
        v29.Rotation = Vector3.new(30, 0, 0, 0);
    end, 
    Spin = function(v30) --[[ Line: 94 ]]
        local l_Time_3 = v30.Time;
        local _ = nil;
        v30.Rotation = Vector3.new(0, l_Time_3 * (1 + l_Time_3) * 240, 0);
    end
};
local v39 = {
    FireLasers = function(v34, _) --[[ Line: 118 ]]
        local l_Body_0 = v34.Body;
        if not l_Body_0 then
            return;
        else
            local l_LaserRight_0 = l_Body_0:FindFirstChild("LaserRight");
            if not l_LaserRight_0 then
                return;
            else
                l_LaserRight_0.Base.Material = Enum.Material.Neon;
                l_LaserRight_0.Lip.Material = Enum.Material.Neon;
                l_LaserRight_0.Lip.Color = Color3.fromRGB(255, 255, 255);
                local l_LaserLeft_0 = l_Body_0:FindFirstChild("LaserLeft");
                if not l_LaserLeft_0 then
                    return;
                else
                    l_LaserLeft_0.Base.Material = Enum.Material.Neon;
                    l_LaserLeft_0.Lip.Material = Enum.Material.Neon;
                    l_LaserLeft_0.Lip.Color = Color3.fromRGB(255, 255, 255);
                    return;
                end;
            end;
        end;
    end
};
local v45 = {
    FireLasers = function(v40, _) --[[ Line: 143 ]]
        local l_Body_1 = v40.Body;
        if not l_Body_1 then
            return;
        else
            local l_LaserRight_1 = l_Body_1:FindFirstChild("LaserRight");
            if l_LaserRight_1 then
                l_LaserRight_1.Base.Material = Enum.Material.SmoothPlastic;
                l_LaserRight_1.Lip.Material = Enum.Material.SmoothPlastic;
                l_LaserRight_1.Lip.Color = Color3.fromRGB(209, 4, 38);
            end;
            local l_LaserLeft_1 = l_Body_1:FindFirstChild("LaserLeft");
            if l_LaserLeft_1 then
                l_LaserLeft_1.Base.Material = Enum.Material.SmoothPlastic;
                l_LaserLeft_1.Lip.Material = Enum.Material.SmoothPlastic;
                l_LaserLeft_1.Lip.Color = Color3.fromRGB(0, 26, 179);
            end;
            return;
        end;
    end
};
v0.Init = function() --[[ Line: 172 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    local v46 = require(script.Parent);
    require(game.ReplicatedStorage.Events).ClientListen("BeeAnimPlay", function(v47, v48) --[[ Line: 177 ]]
        -- upvalues: v46 (copy), v0 (ref)
        local v49 = v46.GetByFEID(v47);
        if not v49 then
            return;
        else
            v0.Play(v49, v48);
            return;
        end;
    end);
end;
v0.Play = function(v50, v51) --[[ Line: 188 ]] --[[ Name: Play ]]
    -- upvalues: v45 (copy), v39 (copy)
    local l_AnimState_0 = v50.AnimState;
    if not l_AnimState_0 then
        return;
    else
        if l_AnimState_0.Anim ~= v51 then
            if v45[l_AnimState_0.Anim] then
                v45[l_AnimState_0.Anim](v50, v51);
            end;
            l_AnimState_0.Anim = v51;
            l_AnimState_0.Time = 0;
            if v39[v51] then
                v39[v51](v50, v51);
            end;
        end;
        return;
    end;
end;
local _ = Vector3.new();
v0.Update = function(v54, v55) --[[ Line: 222 ]] --[[ Name: Update ]]
    -- upvalues: v33 (copy)
    v54.AnimRot = nil;
    local l_AnimState_1 = v54.AnimState;
    if not l_AnimState_1 then
        return;
    else
        if v54.DisableCounter and v54.DisableCounter > 0 then

        end;
        l_AnimState_1.Rotation = nil;
        if not l_AnimState_1.Time then
            l_AnimState_1.Time = 0;
        end;
        l_AnimState_1.Time = l_AnimState_1.Time + v55;
        local v57 = v33[l_AnimState_1.Anim];
        if v57 then
            v57(l_AnimState_1);
        end;
        local _ = v54.Facing;
        local l_Rotation_0 = l_AnimState_1.Rotation;
        if not l_Rotation_0 then
            return;
        else
            v54.AnimRot = CFrame.Angles(math.rad(l_Rotation_0.X), math.rad(l_Rotation_0.Y), (math.rad(l_Rotation_0.Z)));
            return;
        end;
    end;
end;
return v0;
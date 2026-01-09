local v0 = {};
local l_PlayerFlames_0 = workspace:WaitForChild("PlayerFlames");
v0.ActiveFlames = nil;
local v2 = {};
local v3 = {};
local v4 = {};
for v5 = 1, 12 do
    v4[v5] = {};
    v2[v5] = -1;
end;
v0.ActiveFlames = v4;
local v6 = -1;
local v7 = {
    Flame = {
        Rate = 12, 
        Speed = 21, 
        Size = 1.75
    }, 
    Smoke = {
        Rate = 16, 
        Speed = 8
    }
};
local v8 = {
    Flame = {
        Rate = 10, 
        Speed = 6, 
        Size = 1.4
    }, 
    Smoke = {
        Rate = 8, 
        Speed = 3
    }
};
local v9 = {
    Flame = {
        Rate = 6, 
        Speed = 21, 
        Size = 1.75
    }, 
    Smoke = {
        Rate = 16, 
        Speed = 8
    }
};
local v10 = {
    Flame = {
        Rate = 4.5, 
        Speed = 6, 
        Size = 1.4
    }, 
    Smoke = {
        Rate = 10, 
        Speed = 3
    }
};
local l_v7_0 = v7;
local l_v8_0 = v8;
local v13 = nil;
local v14 = true;
local v15 = {};
local v16 = {};
for v17 = 0, 10 do
    v16[v17] = NumberRange.new(v17);
end;
local v18 = -1;
v0.UpdateQualityLevel = function(v19) --[[ Line: 130 ]] --[[ Name: UpdateQualityLevel ]]
    -- upvalues: v18 (ref), l_v8_0 (ref), v10 (copy), v8 (copy), l_v7_0 (ref), v9 (copy), v7 (copy), v13 (ref), v16 (copy), v15 (copy)
    v18 = v19;
    local v20 = math.pow(math.clamp(v19 / 10, 0, 1), 1.5);
    l_v8_0 = {
        Flame = {
            Rate = math.floor(0.5 + (v10.Flame.Rate + (v8.Flame.Rate - v10.Flame.Rate) * v20)), 
            Speed = math.floor(0.5 + (v10.Flame.Speed + (v8.Flame.Speed - v10.Flame.Speed) * v20)), 
            Size = v10.Flame.Size + (v8.Flame.Size - v10.Flame.Size) * v20
        }
    };
    l_v7_0 = {
        Flame = {
            Rate = math.floor(0.5 + (v9.Flame.Rate + (v7.Flame.Rate - v9.Flame.Rate) * v20)), 
            Speed = math.floor(0.5 + (v9.Flame.Speed + (v7.Flame.Speed - v9.Flame.Speed) * v20)), 
            Size = v9.Flame.Size + (v7.Flame.Size - v9.Flame.Size) * v20
        }
    };
    v13 = {
        Flame = {
            Rate = l_v7_0.Flame.Rate - l_v8_0.Flame.Rate, 
            Speed = l_v7_0.Flame.Speed - l_v8_0.Flame.Speed, 
            Size = l_v7_0.Flame.Size - l_v8_0.Flame.Size
        }
    };
    for v21 = 1, 6 do
        local v22 = (v21 - 1) / 5;
        local v23 = math.min(10, (math.floor(l_v8_0.Flame.Speed + v13.Flame.Speed * v22 + 0.5)));
        local v24 = l_v8_0.Flame.Size + v13.Flame.Size * v22;
        v15[v21] = {
            Flame = {
                Rate = l_v8_0.Flame.Rate + v13.Flame.Rate * v22, 
                Speed = v16[v23], 
                Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, v24), 
                    NumberSequenceKeypoint.new(1, 0)
                })
            }
        };
    end;
end;
local v25 = -1;
local function v27() --[[ Line: 196 ]] --[[ Name: resolveQLNext ]]
    -- upvalues: v25 (ref)
    for v26 = 0, 21 do
        if tostring(UserSettings().GameSettings.SavedQualityLevel) == "Enum.SavedQualitySetting.QualityLevel" .. tostring(v26) then
            v25 = v26;
        end;
    end;
end;
UserSettings().GameSettings.Changed:connect(function() --[[ Line: 207 ]]
    -- upvalues: v27 (copy)
    v27();
end);
local v28 = {};
v0.IncrementTicks = function() --[[ Line: 216 ]] --[[ Name: IncrementTicks ]]
    -- upvalues: v0 (copy), v2 (copy), v28 (ref), v3 (copy), v14 (ref), v18 (ref), v27 (copy), v25 (ref), v15 (copy)
    local v29 = false;
    local l_ActiveFlames_0 = v0.ActiveFlames;
    local v31 = {};
    for v32 = 1, 11 do
        v31[v32] = l_ActiveFlames_0[v32 + 1];
        if #v31[v32] > 0 then
            v29 = true;
        else
            v2[v32] = -1;
        end;
    end;
    v31[12] = {};
    v2[12] = -1;
    local v33 = l_ActiveFlames_0[1];
    for _, v35 in ipairs(v33) do
        if v35.A then
            local l_F_0 = v35.F;
            if l_F_0:FindFirstChild("PF") then
                l_F_0.PF.Enabled = false;
            end;
            if l_F_0:FindFirstChild("PS") then
                l_F_0.PS.Enabled = false;
            end;
        end;
    end;
    for _, v38 in ipairs(v28) do
        v38.F:Destroy();
        v3[v38.ID] = nil;
    end;
    v28 = v33;
    v0.ActiveFlames = v31;
    if v14 then
        v14 = false;
        v18 = -1;
        v27();
        v0.UpdateQualityLevel(v25);
    end;
    for v39, v40 in ipairs(v31) do
        local l_Size_0 = v15[math.min(v39, 6)].Flame.Size;
        for _, v43 in ipairs(v40) do
            if v43.A and v43.F:FindFirstChild("PF") then
                v43.F.PF.Size = l_Size_0;
            end;
        end;
    end;
    return v29;
end;
local v44 = false;
v0.RunUpdateLoop = function() --[[ Line: 288 ]] --[[ Name: RunUpdateLoop ]]
    -- upvalues: v44 (ref), v27 (copy), v25 (ref), v18 (ref), v0 (copy), v2 (copy), v15 (copy), v14 (ref)
    v44 = true;
    v27();
    local v45 = 0;
    local v46 = true;
    spawn(function() --[[ Line: 298 ]]
        -- upvalues: v25 (ref), v18 (ref), v0 (ref), v45 (ref), v44 (ref), v46 (ref), v2 (ref), v15 (ref), v14 (ref)
        local v47 = false;
        while true do
            wait(0.125);
            local l_v25_0 = v25;
            if l_v25_0 ~= v18 then
                v18 = l_v25_0;
                v0.UpdateQualityLevel(v25);
            end;
            v45 = v45 + 1;
            v47 = v45 < 8;
            if not v47 then
                v45 = 0;
                if not v0.IncrementTicks() then
                    break;
                end;
            end;
            v47 = false;
            v46 = not v46;
            for v49, v50 in ipairs(v0.ActiveFlames) do
                local v51 = tick();
                if #v50 <= 0 then
                    v2[v49] = v51;
                else
                    local v52 = v2[v49];
                    if v52 < 0 then
                        v52 = tick() - 1;
                    end;
                    local v53 = v51 - v52;
                    local v54 = v15[math.min(v49, 6)];
                    if v54 then
                        local v55 = math.floor(v53 * v54.Flame.Rate);
                        if v55 > 0 then
                            local v56 = nil;
                            v56 = if v46 then math.max(1, (math.floor(v55 * 0.5 + 0.5))) else 0;
                            v2[v49] = v51;
                            local l_Speed_0 = v54.Flame.Speed;
                            for _, v59 in ipairs(v50) do
                                local l_F_1 = v59.F;
                                if l_F_1:FindFirstChild("PF") then
                                    l_F_1.PF.Speed = l_Speed_0;
                                    l_F_1.PF:Emit(v55);
                                    if v59.M then
                                        l_F_1.PS:Emit(v56);
                                    end;
                                end;
                            end;
                        end;
                    else
                        v14 = true;
                    end;
                end;
            end;
        end;
        v44 = false;
    end);
end;
v0.AddFlame = function(v61, v62, v63, v64, v65) --[[ Line: 417 ]] --[[ Name: AddFlame ]]
    -- upvalues: v6 (ref), l_PlayerFlames_0 (copy), v0 (copy), v3 (copy), v14 (ref), v18 (ref), v27 (copy), v25 (ref), v15 (copy), v44 (ref)
    if v6 < 0 then
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        if not l_LocalPlayer_0 then
            return;
        else
            v6 = l_LocalPlayer_0.UserId;
        end;
    end;
    local v67 = script.FlamesTest:Clone();
    v67.Name = "Flm" .. v63;
    v67.Position = v61;
    v67.Parent = l_PlayerFlames_0;
    v67.Sound:Play();
    if v65 then
        v67.PF.Color = script.DarkFlame.PF.Color;
    end;
    game:GetService("Debris"):AddItem(v67, 14);
    local v68 = v6 == v64;
    if not v68 then
        if v65 then
            v67.PF.Color = script.OtherPFDark.Color;
        else
            v67.PF.Color = script.OtherPF.Color;
        end;
    end;
    local v69 = math.min(v62, 12);
    local v70 = v0.ActiveFlames[v69];
    local v71 = {
        A = true, 
        F = v67, 
        M = v68, 
        ID = v63, 
        D = v65
    };
    table.insert(v70, v71);
    v3[v63] = v71;
    if v14 then
        v14 = false;
        v18 = -1;
        v27();
        v0.UpdateQualityLevel(v25);
    end;
    v67.PF.Size = v15[math.min(v69, 6)].Flame.Size;
    if not v44 then
        v0.RunUpdateLoop();
    end;
end;
v0.MakeFlameDark = function(v72) --[[ Line: 499 ]] --[[ Name: MakeFlameDark ]]
    -- upvalues: v3 (copy)
    local v73 = v3[v72];
    if not v73 then
        return;
    elseif v73.D then
        return;
    elseif v73.M then
        v73.F.PF.Color = script.DarkFlame.PF.Color;
        return;
    else
        v73.F.PF.Color = script.OtherPFDark.Color;
        return;
    end;
end;
v0.DestroyFlame = function(v74) --[[ Line: 525 ]] --[[ Name: DestroyFlame ]]
    -- upvalues: v3 (copy)
    local v75 = v3[v74];
    if not v75 then
        return;
    elseif not v75.A or not v75.F then
        return;
    else
        v75.A = false;
        local l_F_2 = v75.F;
        if l_F_2:FindFirstChild("PF") then
            l_F_2.PF.Enabled = false;
        end;
        if l_F_2:FindFirstChild("PS") then
            l_F_2.PS.Enabled = false;
        end;
        l_F_2:Destroy();
        return;
    end;
end;
v0.Run = function(v77) --[[ Line: 562 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy)
    local l_A_0 = v77.A;
    if l_A_0 == "N" then
        v0.AddFlame(v77.P, v77.T, v77.FID, v77.PID, v77.D);
        return;
    else
        if l_A_0 == "D" then
            v0.DestroyFlame(v77.FID);
        end;
        return;
    end;
end;
return v0;
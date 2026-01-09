local v0 = {};
local v1 = require(game.ReplicatedStorage.Gui.Tiles);
local v2 = require(game.ReplicatedStorage.OsTime);
local v3 = require(game.ReplicatedStorage.Buffs);
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v29 = {
    SetCombo = function(v7, v8) --[[ Line: 18 ]]
        if v8 == nil then
            v8 = 1;
        end;
        v7.Combo = v8;
        if v7.BuffDef.DisplayAsPercent then
            local v9 = math.max(1, (math.floor(math.clamp(v8 / v7.BuffDef.MaxCombo, 0, 1) * 100))) .. "%";
            v7.Combo = v8;
            v7:SetText(v9);
            return;
        elseif v8 > 1 then
            v7:SetText("x" .. v8);
            return;
        else
            v7:SetText("");
            return;
        end;
    end, 
    UpdateScalingText = function(v10) --[[ Line: 43 ]]
        if v10.BuffDef.HideText then
            return;
        else
            local l_ScalingMod_0 = v10.ScalingMod;
            l_ScalingMod_0.Start = v10.TimerStart;
            l_ScalingMod_0.Dur = v10.TimerDur;
            local v12 = require(game.ReplicatedStorage.StatModifiers);
            local v13 = nil;
            if v10.BuffDef.ShowTimePercentText then
                v13 = tostring(math.floor(v12.ResolveModDurPercentRemaining(l_ScalingMod_0) * 100) + 1) .. "%";
            else
                local v14 = v12.ResolveModValue(l_ScalingMod_0);
                if l_ScalingMod_0.Op == "Add" then
                    if v10.BuffDef.DisplayAsPercent then
                        local l_v14_0 = v14;
                        if type(l_v14_0) == "number" then
                            l_v14_0 = math.floor(l_v14_0 * 100 + 0.5);
                        end;
                        v13 = "+" .. tostring(l_v14_0) .. "%";
                    else
                        if type(v14) == "number" then
                            v14 = math.floor(v14 * 100 + 0.5) / 100;
                        end;
                        v13 = "+" .. tostring(v14);
                    end;
                elseif l_ScalingMod_0.Op == "Mul" then
                    if type(v14) == "number" then
                        v14 = math.floor(v14 * 100 + 0.5) / 100;
                    end;
                    v13 = tostring(v14);
                    local v16 = string.len(v13);
                    if v16 == 1 then
                        v13 = v13 .. ".";
                    elseif v16 == 0 then
                        v13 = "0.";
                    end;
                    while string.len(v13) < 4 do
                        v13 = v13 .. "0";
                    end;
                    v13 = "x" .. v13;
                end;
            end;
            v10:SetText(v13);
            return;
        end;
    end, 
    SetBuffTimer = function(v17, v18, v19) --[[ Line: 144 ]]
        v17:SetTimer(v18, v19);
        if v17.BuffDef.ShowTimerText then
            return;
        else
            if v17.ScalingMod and not v17.StartedScalingTextThread then
                v17.StartedScalingTextThread = true;
                spawn(function() --[[ Line: 164 ]]
                    -- upvalues: v17 (copy)
                    while v17.Alive do
                        v17:UpdateScalingText();
                        wait(0.1);
                    end;
                end);
            end;
            return;
        end;
    end, 
    SetCount = function(v20, v21) --[[ Line: 178 ]]
        v20:SetText(v21);
    end, 
    Update = function(v22, v23, v24, v25, v26, v27) --[[ Line: 199 ]]
        -- upvalues: v3 (copy)
        local v28 = v3.Get(v23);
        if v26 == nil then
            v26 = 1;
        end;
        if v28.Stack == "Combo" then
            v27 = v28.Mods;
        end;
        v22.Buff = v23;
        v22.BuffDef = v28;
        v22.Tag = v23;
        v22.Mods = v27;
        if v27 and #v27 > 0 and v27[1].ScaleWithDur then
            v22.ScalingMod = v27[1];
        end;
        if v22.Grid then
            v22:SetBuffTimer(v24, v25);
        else
            v22.TimerStart = v24;
            v22.TimerDur = v25;
        end;
        v22:SetBackgroundColor(v28.Color or Color3.fromRGB(255, 255, 0));
        if not v22.ScalingMod then
            if v28.VisualCount then
                v22:SetCount(v28.VisualCount);
            else
                v22:SetCombo(v26);
            end;
        end;
        if v28.IconColor then
            v22:SetIconColor(v28.IconColor);
        end;
        if v28.BackgroundTransparency then
            v22:SetBackgroundTransparency(v28.BackgroundTransparency);
        end;
        v22:SetIconImage(v28.Icon);
    end
};
v0.New = function(v30, v31, v32, v33, v34, v35) --[[ Line: 270 ]] --[[ Name: New ]]
    -- upvalues: v3 (copy), v1 (copy), v29 (copy), v2 (copy)
    local v36 = v3.Get(v30);
    if not v36 then
        return nil;
    else
        if v36.VariableDur then
            v32 = v34[1].Dur;
        end;
        if v36.VisualCombo then
            for _, v38 in ipairs(v34) do
                if v38.VisualCombo then
                    v33 = v38.VisualCombo;
                    break;
                end;
            end;
        end;
        if v36.ModSorter then
            table.sort(v34, v36.ModSorter);
        end;
        local v39 = v1.NewTile();
        v39.BuffDef = v36;
        v39.Tags = v35;
        for v40, v41 in pairs(v29) do
            v39[v40] = v41;
        end;
        v39:Update(v30, v31, v32, v33, v34);
        v39:SetMouseoverDesc(function() --[[ Line: 316 ]]
            -- upvalues: v39 (copy), v3 (ref), v2 (ref)
            if v39.Mods then
                for _, v43 in ipairs(v39.Mods) do
                    v43.Start = v39.TimerStart;
                    v43.Dur = v39.TimerDur;
                end;
            end;
            local v44 = v3.GetDesc(v39.Buff, v39.Combo, nil, v39.Mods);
            if v39.TimerStart and v39.TimerDur then
                local v45 = v39.TimerDur - (math.floor((v2())) - v39.TimerStart);
                v44 = v44 .. "\n" .. require(game.ReplicatedStorage.TimeString)(v45);
            end;
            return v44;
        end);
        return v39;
    end;
end;
v0.RegisterListeners = function(v46, v47, v48) --[[ Line: 359 ]] --[[ Name: RegisterListeners ]]
    -- upvalues: v4 (ref), v5 (ref), v6 (ref), v3 (copy), v0 (copy), v2 (copy)
    local v49 = require(game.ReplicatedStorage.Events);
    v4 = v46;
    v5 = v47;
    v6 = v48;
    v49.ClientListen("ServerBuffEvent", function(v50, v51, v52, v53, v54, v55) --[[ Line: 368 ]]
        -- upvalues: v46 (copy), v3 (ref), v47 (copy), v0 (ref), v2 (ref)
        local v56 = nil;
        local l_v46_0 = v46;
        if v51 ~= nil then
            local _ = require(game.ReplicatedStorage.Buffs);
            v56 = v3.Get(v51);
            if not v56 then
                print("Error: No buff named " .. tostring(v51));
                return;
            else
                l_v46_0 = if v56.DisplayPermanent then v47 else v46;
            end;
        end;
        if v50 == "Apply" or v50 == "Continue" then
            local v59 = l_v46_0.TilesByTag[v51];
            if v59 then
                v59:Update(v51, v52, v53, v54, v55);
                if v3.Get(v51).FillDur then
                    v59:Pop(UDim2.new(0.8, 0, 0.8, 0));
                    return;
                else
                    v59:Pop();
                    return;
                end;
            else
                local v60 = v3.Get(v51);
                if v60 == nil then
                    return;
                elseif v60.Hidden then
                    return;
                else
                    v59 = v0.New(v51, v52, v53, v54, v55);
                    l_v46_0:AddTile(v59);
                    if v53 then
                        v59.TimerDur = v53;
                    end;
                    if v59.TimerDur then
                        v59:SetBuffTimer(v59.TimerStart, v59.TimerDur);
                    end;
                    return;
                end;
            end;
        elseif v50 == "ChangeCombo" then
            local v61 = l_v46_0.TilesByTag[v51];
            if not v61 then
                return;
            else
                v61:SetCombo(v54);
                if v61.TimerDur then
                    v61:SetBuffTimer(v2(), v61.TimerDur);
                end;
                v61:Pop();
                return;
            end;
        elseif v50 == "RemoveLostOnDeath" then
            local v62 = {};
            for _, v64 in ipairs(l_v46_0.TileList) do
                if v64.Buff and v3.Get(v64.Buff).LostOnDeath then
                    table.insert(v62, v64);
                end;
            end;
            for _, v66 in ipairs(v62) do
                v66:Destroy();
            end;
            l_v46_0:PackDown();
            return;
        elseif v50 == "RemoveAll" then
            local v67 = {};
            for _, v69 in ipairs(l_v46_0.TileList) do
                if v69.Buff then
                    table.insert(v67, v69);
                end;
            end;
            for _, v71 in ipairs(v67) do
                v71:Destroy();
            end;
            l_v46_0:PackDown();
            return;
        elseif v50 == "Remove" then
            local v72 = l_v46_0.TilesByTag[v51];
            if v72 then
                v72:Destroy();
                l_v46_0:PackDown();
            end;
            return;
        elseif v50 == "ChangeStartTime" then
            local v73 = l_v46_0.TilesByTag[v51];
            if not v73 then
                return;
            else
                if v73.TimerDur then
                    v73:SetBuffTimer(v52, v73.TimerDur);
                end;
                return;
            end;
        else
            return;
        end;
    end);
    v49.ClientCall("ClientBuffsInit");
end;
v0.GetBuffInfo = function(v74) --[[ Line: 579 ]] --[[ Name: GetBuffInfo ]]
    -- upvalues: v4 (ref), v5 (ref)
    if not v4 then
        return nil;
    else
        local v75 = v4.TilesByTag[v74] or v5.TilesByTag[v74];
        if not v75 then
            return nil, nil;
        else
            return v75.TimerStart, v75.Combo;
        end;
    end;
end;
v0.GetBuffTile = function(v76) --[[ Line: 604 ]] --[[ Name: GetBuffTile ]]
    -- upvalues: v4 (ref), v5 (ref)
    if not v4 then
        return nil;
    else
        return v4.TilesByTag[v76] or v5.TilesByTag[v76];
    end;
end;
return v0;
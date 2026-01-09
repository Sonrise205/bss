local v0 = {};
local v1 = require(game.ReplicatedStorage.Gui.Tiles);
local _ = require(game.ReplicatedStorage.OsTime);
local v3 = require(game.ReplicatedStorage.PlayerAbilities);
local _ = require(game.ReplicatedStorage.NumberCommas);
local v5 = require(game.ReplicatedStorage.OsTime);
local v6 = require(game.ReplicatedStorage.TimeString);
local v11 = {
    Update = function(v7, v8) --[[ Line: 20 ]]
        -- upvalues: v3 (copy)
        v7.Progress = v8;
        local v9 = v3.Get(v7.Tag);
        if v9.Color then
            v7:SetBackgroundColor(v9.Color);
        end;
        if v9.IconColor then
            v7:SetIconColor(v9.IconColor);
        end;
        if v9.BackgroundTransparency then
            v7:SetBackgroundTransparency(v9.BackgroundTransparency);
        end;
        v7:SetText(v8[1]);
    end, 
    Use = function(v10) --[[ Line: 47 ]]
        v10:PopUp();
        v10:SetText("");
    end
};
v0.New = function(v12, v13, _) --[[ Line: 56 ]] --[[ Name: New ]]
    -- upvalues: v3 (copy), v1 (copy), v11 (copy)
    local v15 = v3.Get(v12);
    if not v15 then
        return nil;
    else
        local v16 = v1.NewTile();
        for v17, v18 in pairs(v11) do
            v16[v17] = v18;
        end;
        v16.Passive = v12;
        v16.Tag = v12;
        v16:Update(v13);
        if v15.HideTriggerCount then
            v16:SetText("");
        end;
        v16:SetMouseoverDesc(function() --[[ Line: 76 ]]
            -- upvalues: v16 (copy), v15 (copy)
            return "Passive: " .. v16.Passive .. "" .. "\n" .. (v15.Description or "n/a");
        end);
        if script:FindFirstChild(v12 .. " Icon") then
            v16:SetIconImage(script:FindFirstChild(v12 .. " Icon").Texture);
            v16:SetBackgroundTransparency(1);
        end;
        return v16;
    end;
end;
local function v25(v19, v20, v21) --[[ Line: 110 ]] --[[ Name: tileCooldownLoop ]]
    -- upvalues: v5 (copy), v6 (copy), v3 (copy)
    if not v19.Obj then
        return;
    else
        v19:SetIconTransparency(0.75);
        v19:SetTextColor(Color3.fromRGB(194, 96, 86));
        while v19.CooldownLoopId == v21 do
            local v22 = v5();
            if v20 > v22 then
                local v23 = math.max(0, v20 - v22);
                v19:SetText(v6(v23));
                wait(1);
                if not v19.Obj then
                    return;
                end;
            else
                break;
            end;
        end;
        if v19.CooldownLoopId == v21 then
            v19:SetIconTransparency(0);
            v19:SetTextColor(Color3.fromRGB(255, 255, 255));
            local v24 = v3.Get(v19.Passive);
            if v24 then
                if v24.HideTriggerCount then
                    v19:SetText("");
                else
                    v19:SetText("0");
                end;
            end;
            v19:PopUp();
        end;
        return;
    end;
end;
local function _(v26, v27) --[[ Line: 157 ]] --[[ Name: startTileCooldown ]]
    -- upvalues: v25 (copy)
    local v28 = (v26.CooldownLoopId or 0) + 1;
    v26.CooldownLoopId = v28;
    spawn(function() --[[ Line: 165 ]]
        -- upvalues: v25 (ref), v26 (copy), v27 (copy), v28 (ref)
        v25(v26, v27, v28);
    end);
end;
v0.RegisterListeners = function(_, _, v32) --[[ Line: 175 ]] --[[ Name: RegisterListeners ]]
    -- upvalues: v0 (copy), v5 (copy), v25 (copy), v3 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("PlayerAbilityEvent", function(v33) --[[ Line: 181 ]]
        -- upvalues: v32 (copy), v0 (ref), v5 (ref), v25 (ref), v3 (ref)
        for v34, v35 in pairs(v33) do
            if v35.Action == "Add" then
                if v32.TilesByTag[v34] then
                    return;
                else
                    local v36 = v33.Values or {
                        0
                    };
                    local v37 = v0.New(v34, v36, 0);
                    if v37 then
                        v32:AddTile(v37);
                        if v35.CooldownUntil and v35.CooldownUntil > v5() then
                            local l_v37_0 = v37;
                            local l_CooldownUntil_0 = v35.CooldownUntil;
                            local v40 = (l_v37_0.CooldownLoopId or 0) + 1;
                            l_v37_0.CooldownLoopId = v40;
                            do
                                local l_v40_0 = v40;
                                spawn(function() --[[ Line: 165 ]]
                                    -- upvalues: v25 (ref), l_v37_0 (copy), l_CooldownUntil_0 (copy), l_v40_0 (ref)
                                    v25(l_v37_0, l_CooldownUntil_0, l_v40_0);
                                end);
                            end;
                        end;
                    end;
                end;
            elseif v35.Action == "Remove" then
                local v42 = v32.TilesByTag[v34];
                if not v42 then
                    return;
                else
                    v42:Destroy();
                    v32:PackDown();
                end;
            elseif v35.Action == "Update" then
                local v43 = v32.TilesByTag[v34];
                if not v43 then
                    return;
                elseif v3.Get(v43.Passive).HideTriggerCount then
                    return;
                else
                    v43:SetText(v35.Values[1]);
                end;
            elseif v35.Action == "Use" then
                local v44 = v32.TilesByTag[v34];
                if not v44 then
                    return;
                else
                    if not v3.Get(v44.Passive).HideTriggerCount then
                        v44:SetText("0");
                    end;
                    v44:PopUp();
                    if v35.CooldownUntil and v35.CooldownUntil > v5() then
                        local l_CooldownUntil_1 = v35.CooldownUntil;
                        local v46 = (v44.CooldownLoopId or 0) + 1;
                        v44.CooldownLoopId = v46;
                        do
                            local l_v46_0 = v46;
                            spawn(function() --[[ Line: 165 ]]
                                -- upvalues: v25 (ref), v44 (copy), l_CooldownUntil_1 (copy), l_v46_0 (ref)
                                v25(v44, l_CooldownUntil_1, l_v46_0);
                            end);
                        end;
                    end;
                end;
            end;
        end;
    end);
end;
return v0;
local function v6(_, v1) --[[ Line: 4 ]] --[[ Name: checkReqs ]]
    local l_Requirements_0 = v1:FindFirstChild("Requirements");
    if l_Requirements_0 == nil then
        return true;
    else
        l_Requirements_0 = require(l_Requirements_0);
        local v3 = require(game.ReplicatedStorage.ClientStatCache);
        local v4 = require(game.ReplicatedStorage.StatReqs);
        local v5 = v3:Get();
        return v4.Check(v5, l_Requirements_0), l_Requirements_0;
    end;
end;
local v7 = nil;
local function v21(_, v9, v10) --[[ Line: 25 ]] --[[ Name: checkOffCooldown ]]
    local v11 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v11 then
        return;
    else
        local l_ToyTimes_0 = v11.ToyTimes;
        if not l_ToyTimes_0 then
            l_ToyTimes_0 = {};
            v11.ToyTimes = l_ToyTimes_0;
        end;
        local v13 = math.floor((require(game.ReplicatedStorage.OsTime)()));
        if v9:FindFirstChild("Cooldown") then
            local l_Value_0 = v9.Cooldown.Value;
            local v15 = v13 - (l_ToyTimes_0[v9.Name] or 0);
            if v15 < l_Value_0 then
                return false, l_Value_0 - v15;
            end;
        end;
        if v9:FindFirstChild("PlaytimeCooldown") then
            local l_Value_1 = v9.PlaytimeCooldown.Value;
            local l_ToyPlaytimes_0 = v11.ToyPlaytimes;
            if not l_ToyPlaytimes_0 then
                l_ToyPlaytimes_0 = {};
                v11.ToyPlaytimes = l_ToyPlaytimes_0;
            end;
            local v18 = l_ToyPlaytimes_0[v9.Name] or 0;
            local v19 = require(game.ReplicatedStorage.StatTools).GetTotalPlaytime(v11, true) or 0;
            local v20 = v19 - v18;
            if v20 < l_Value_1 then
                return false, l_Value_1 - v20, true;
            elseif v10 then
                l_ToyPlaytimes_0[v9.Name] = v19;
            end;
        end;
        if v10 then
            l_ToyTimes_0[v9.Name] = v13;
        end;
        return true;
    end;
end;
return {
    Search = function(v22) --[[ Line: 94 ]] --[[ Name: Search ]]
        -- upvalues: v7 (ref)
        local l_Character_0 = v22.Character;
        if l_Character_0 == nil then
            return nil;
        elseif not l_Character_0.PrimaryPart then
            return nil;
        elseif v22:GetAttribute("CurrentZone") ~= nil then
            return;
        else
            if not v7 then
                v7 = {};
                local v24 = require(game.ReplicatedFirst.PlaceInfo);
                local l_v24_0 = v24 --[[ copy: 2 -> 22 ]];
                local function v26(v27, v28) --[[ Line: 110 ]] --[[ Name: findValidToys ]]
                    -- upvalues: l_v24_0 (copy), v7 (ref), v26 (copy)
                    if v27:IsA("Model") then
                        v28 = false;
                        if (if v27:FindFirstChild("PlaceType") then v27.PlaceType.Value else "Main") == l_v24_0.PlaceType then
                            table.insert(v7, v27);
                        end;
                    end;
                    if v28 and v27:IsA("Folder") then
                        for _, v30 in pairs(v27:GetChildren()) do
                            v26(v30, v28);
                        end;
                    end;
                    return nil;
                end;
                v26(game.Workspace.Toys, true);
            end;
            local l_Position_0 = l_Character_0.PrimaryPart.Position;
            local l_X_0 = l_Position_0.X;
            local l_Y_0 = l_Position_0.Y;
            local l_Z_0 = l_Position_0.Z;
            local v35 = nil;
            for _, v37 in pairs(v7) do
                local l_Platform_0 = v37:FindFirstChild("Platform");
                if l_Platform_0 then
                    local l_Position_1 = l_Platform_0.Position;
                    if l_Position_1.Y <= l_Y_0 and l_Y_0 < l_Position_1.Y + 10 then
                        local v40 = Vector2.new(l_Position_1.X, l_Position_1.Z) - Vector2.new(l_X_0, l_Z_0);
                        if v40:Dot(v40) <= 144 then
                            local v41 = false;
                            local l_HideRequirements_0 = v37:FindFirstChild("HideRequirements");
                            if l_HideRequirements_0 then
                                l_HideRequirements_0 = require(l_HideRequirements_0);
                                local v43 = require(game.ReplicatedStorage.ClientStatCache);
                                local v44 = require(game.ReplicatedStorage.StatReqs);
                                local v45 = v43:Get();
                                v41 = v44.Check(v45, l_HideRequirements_0);
                            end;
                            if not v41 then
                                return v37;
                            end;
                        end;
                    end;
                end;
            end;
            return v35;
        end;
    end, 
    ButtonText = function(v46, v47) --[[ Line: 179 ]] --[[ Name: ButtonText ]]
        -- upvalues: v6 (copy), v21 (copy)
        if v47:FindFirstChild("Busy") and v47.Busy.Value then
            local l_BusyMessage_0 = v47:FindFirstChild("BusyMessage");
            if l_BusyMessage_0 then
                l_BusyMessage_0 = l_BusyMessage_0.Value;
            else
                l_BusyMessage_0 = "A challenge is in progress";
            end;
            return l_BusyMessage_0, "Red", true;
        else
            local l_RBCDisable_0 = v47:FindFirstChild("RBCDisable");
            if l_RBCDisable_0 and l_RBCDisable_0.Value then
                local v50 = require(game.ReplicatedStorage.ClientStatCache):Get();
                if v50 and require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(v50) then
                    return "You can't use this during a Robo Bear Challenge round", "Red", true;
                end;
            end;
            local v51, v52 = v6(v46, v47);
            local v53 = nil;
            local v54 = false;
            local l_UseMessage_0 = v47:FindFirstChild("UseMessage");
            if l_UseMessage_0 then
                if l_UseMessage_0:IsA("StringValue") then
                    l_UseMessage_0 = l_UseMessage_0.Value;
                elseif l_UseMessage_0:IsA("ModuleScript") then
                    local v56 = require(l_UseMessage_0);
                    local _ = nil;
                    local v58, v59, v60, v61 = v56();
                    l_UseMessage_0 = v58;
                    v53 = v59;
                    v54 = v60;
                    if v61 then
                        return l_UseMessage_0, v53, v54, true;
                    end;
                else
                    l_UseMessage_0 = "Error, tell Onett";
                end;
            else
                l_UseMessage_0 = "Use the " .. v47.Name;
            end;
            if v51 then
                local v62, v63, v64 = v21(v46, v47);
                if not v62 then
                    v53 = "Red";
                    l_UseMessage_0 = l_UseMessage_0 .. " (" .. require(game.ReplicatedStorage.TimeString)((math.floor(v63)));
                    l_UseMessage_0 = if v64 then l_UseMessage_0 .. " Playtime)" else l_UseMessage_0 .. ")";
                    v54 = true;
                end;
                return l_UseMessage_0, v53, v54, true;
            else
                v53 = "Red";
                v54 = true;
                if v52 then
                    local v65 = require(game.ReplicatedStorage.StatReqs).Desc(v52);
                    if not v65 then
                        v65 = l_UseMessage_0;
                    else
                        v65 = v65 .. " to " .. l_UseMessage_0;
                    end;
                    return v65, v53, true;
                else
                    return "error", v53, v54;
                end;
            end;
        end;
    end, 
    ButtonEffect = function(v66, v67) --[[ Line: 301 ]] --[[ Name: ButtonEffect ]]
        -- upvalues: v6 (copy), v21 (copy)
        if v67:FindFirstChild("Busy") and v67.Busy.Value then
            return;
        elseif not v6(v66, v67) then
            return;
        elseif not v21(v66, v67, true) then
            return;
        else
            if v67:FindFirstChild("ClientEffect") then
                require(v67.ClientEffect)();
            end;
            if v67:FindFirstChild("ServerEffect") then
                require(game.ReplicatedStorage.Events).ClientCall("ToyEvent", v67.Name);
            end;
            return;
        end;
    end
};
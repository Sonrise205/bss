local v0 = {};
local v1 = {};
local function v27(v2) --[[ Line: 11 ]] --[[ Name: loadType ]]
    -- upvalues: v1 (copy)
    local v3 = require(v2);
    v3.Name = v2.Name;
    v1[v2.Name] = v3;
    local v4 = v2:FindFirstChildWhichIsA("Model"):Clone();
    v4.Name = v2.Name;
    if v4:FindFirstChild("Humanoid") then
        v4.Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        v4.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v4.Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll;
    end;
    if not v4.Head:FindFirstChild("GuiAttachment") then
        local l_Attachment_0 = Instance.new("Attachment");
        l_Attachment_0.Name = "GuiAttachment";
        l_Attachment_0.Position = Vector3.new(0, 4, 0, 0);
        l_Attachment_0.Parent = v4.Head;
    end;
    local l_BoolValue_0 = Instance.new("BoolValue");
    l_BoolValue_0.Name = "Immune";
    l_BoolValue_0.Value = false;
    l_BoolValue_0.Parent = v4;
    if v3.AggroDist then
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Name = "AggroDist";
        l_NumberValue_0.Parent = v4;
        local l_AggroDist_0 = v3.AggroDist;
        if type(l_AggroDist_0) == "function" then
            l_AggroDist_0 = l_AggroDist_0(1);
        end;
        l_NumberValue_0.Value = l_AggroDist_0;
    end;
    if v3.Behavior then
        local l_StringValue_0 = Instance.new("StringValue");
        l_StringValue_0.Name = "Behavior";
        l_StringValue_0.Value = v3.Behavior;
        l_StringValue_0.Parent = v4;
    end;
    local l_StringValue_1 = Instance.new("StringValue");
    l_StringValue_1.Name = "MonsterType";
    l_StringValue_1.Value = v2.Name;
    l_StringValue_1.Parent = v4;
    v3.Model = v4;
    local l_Stats_0 = v3.Stats;
    if not l_Stats_0.JumpPower then
        if l_Stats_0.LungePower then
            l_Stats_0.JumpPower = l_Stats_0.LungePower;
        else
            l_Stats_0.JumpPower = 30;
        end;
    end;
    local l_Configuration_0 = Instance.new("Configuration");
    l_Configuration_0.Name = "Config";
    l_Configuration_0.Parent = v4;
    local function _(v13, v14) --[[ Line: 106 ]] --[[ Name: addConfigStat ]]
        -- upvalues: l_Stats_0 (copy), l_Configuration_0 (copy)
        local l_NumberValue_1 = Instance.new("NumberValue");
        local v16 = l_Stats_0[v13];
        if v16 == nil then
            v16 = v14;
            l_Stats_0[v13] = v14;
        end;
        if type(v16) == "function" then
            v16 = v16(1);
        end;
        l_NumberValue_1.Name = v13;
        l_NumberValue_1.Value = v16;
        l_NumberValue_1.Parent = l_Configuration_0;
    end;
    local l_NumberValue_2 = Instance.new("NumberValue");
    local l_Health_0 = l_Stats_0.Health;
    if l_Health_0 == nil then
        l_Health_0 = 10;
        l_Stats_0.Health = 10;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "Health";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.Defense;
    if l_Health_0 == nil then
        l_Health_0 = 0;
        l_Stats_0.Defense = 0;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "Defense";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.WalkSpeed;
    if l_Health_0 == nil then
        l_Health_0 = 16;
        l_Stats_0.WalkSpeed = 16;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "WalkSpeed";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.AttackPower;
    if l_Health_0 == nil then
        l_Health_0 = 20;
        l_Stats_0.AttackPower = 20;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "AttackPower";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.LungePower;
    if l_Health_0 == nil then
        l_Health_0 = 30;
        l_Stats_0.LungePower = 30;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "LungePower";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.JumpPower;
    if l_Health_0 == nil then
        l_Health_0 = 30;
        l_Stats_0.JumpPower = 30;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "JumpPower";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.TargetingDistance;
    if l_Health_0 == nil then
        l_Health_0 = 14;
        l_Stats_0.TargetingDistance = 14;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "TargetingDistance";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.RespawnCooldown;
    if l_Health_0 == nil then
        l_Health_0 = 60;
        l_Stats_0.RespawnCooldown = 60;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "RespawnCooldown";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.AttackRadius;
    if l_Health_0 == nil then
        l_Health_0 = 6;
        l_Stats_0.AttackRadius = 6;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "AttackRadius";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.AttackDelay;
    if l_Health_0 == nil then
        l_Health_0 = 3;
        l_Stats_0.AttackDelay = 3;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "AttackDelay";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.AimingPeriod;
    if l_Health_0 == nil then
        l_Health_0 = 2.9;
        l_Stats_0.AimingPeriod = 2.9;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "AimingPeriod";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.LungeBackDelay;
    if l_Health_0 == nil then
        l_Health_0 = 0.5;
        l_Stats_0.LungeBackDelay = 0.5;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "LungeBackDelay";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = Instance.new("NumberValue");
    l_Health_0 = l_Stats_0.LungeAttackDuration;
    if l_Health_0 == nil then
        l_Health_0 = 1;
        l_Stats_0.LungeAttackDuration = 1;
    end;
    if type(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.Name = "LungeAttackDuration";
    l_NumberValue_2.Value = l_Health_0;
    l_NumberValue_2.Parent = l_Configuration_0;
    l_NumberValue_2 = v4:FindFirstChild("Humanoid");
    if l_NumberValue_2 == nil then
        l_NumberValue_2 = Instance.new("Humanoid");
        l_NumberValue_2.Parent = v4;
    end;
    l_Health_0 = l_Stats_0.Health;
    if typeof(l_Health_0) == "function" then
        l_Health_0 = l_Health_0(1);
    end;
    l_NumberValue_2.MaxHealth = l_Health_0;
    l_NumberValue_2.Health = l_Health_0;
    l_NumberValue_2.WalkSpeed = l_Stats_0.WalkSpeed;
    local function _(v20, v21, v22) --[[ Line: 162 ]] --[[ Name: addComponent ]]
        -- upvalues: v4 (ref)
        local v23 = Instance.new(v21);
        v23.Name = v20;
        v23.Parent = v4;
        if v22 then
            v23.Value = v22;
        end;
    end;
    local l_BoolValue_1 = Instance.new("BoolValue");
    l_BoolValue_1.Name = "Paused";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("NumberValue");
    l_BoolValue_1.Name = "Level";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("Vector3Value");
    l_BoolValue_1.Name = "Destination";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("ObjectValue");
    l_BoolValue_1.Name = "Target";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("BoolValue");
    l_BoolValue_1.Name = "Finished";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("ObjectValue");
    l_BoolValue_1.Name = "Home";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("StringValue");
    l_BoolValue_1.Name = "Command";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("NumberValue");
    l_BoolValue_1.Name = "StartTime";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("ObjectValue");
    l_BoolValue_1.Name = "LookAt";
    l_BoolValue_1.Parent = v4;
    l_BoolValue_1 = Instance.new("Vector3Value");
    l_BoolValue_1.Name = "AimingDir";
    l_BoolValue_1.Parent = v4;
    if v3.Timeout then
        l_BoolValue_1 = v3.Timeout;
        local l_NumberValue_3 = Instance.new("NumberValue");
        l_NumberValue_3.Name = "Timeout";
        l_NumberValue_3.Parent = v4;
        if l_BoolValue_1 then
            l_NumberValue_3.Value = l_BoolValue_1;
        end;
    end;
    if v3.NoTimeout then
        l_BoolValue_1 = Instance.new("BoolValue");
        l_BoolValue_1.Name = "NoTimeout";
        l_BoolValue_1.Parent = v4;
        l_BoolValue_1.Value = true;
    end;
    if v3.AttackAllPlayers then
        l_BoolValue_1 = Instance.new("BoolValue");
        l_BoolValue_1.Name = "AttackAllPlayers";
        l_BoolValue_1.Parent = v4;
        l_BoolValue_1.Value = true;
    end;
end;
for _, v29 in ipairs(script:GetChildren()) do
    if v29:IsA("ModuleScript") then
        v27(v29);
    end;
end;
v0.Get = function(v30) --[[ Line: 205 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v30];
end;
local function _(v31, v32, v33) --[[ Line: 209 ]] --[[ Name: statByLvl ]]
    if type(v31) == "number" then
        return v33 + v31 * (v32 - 1);
    else
        return v31(v32);
    end;
end;
v0.Make = function(v35, v36) --[[ Line: 217 ]] --[[ Name: Make ]]
    -- upvalues: v1 (copy)
    local v37 = v1[v35];
    if v37 == nil then
        return nil;
    else
        local v38 = v37.Model:Clone();
        v38.PrimaryPart = v38:FindFirstChild("HumanoidRootPart") or v38:FindFirstChild("Torso") or v38:FindFirstChild("UpperTorso");
        if v38:FindFirstChild("BugLegs") then
            require(game.ReplicatedStorage.Utils.BugLegAnimate)(v38.BugLegs);
        end;
        if v36 and v36 > 1 then
            local l_LevelBonuses_0 = v37.Stats.LevelBonuses;
            if l_LevelBonuses_0 then
                for v40, v41 in pairs(l_LevelBonuses_0) do
                    local v42 = v37.Stats[v40] or 0;
                    local v43 = if type(v41) == "number" then v42 + v41 * (v36 - 1) else v41(v36);
                    if v40 == "Health" then
                        v42 = v38.Humanoid;
                        v42.MaxHealth = v43;
                        v42.Health = v43;
                    elseif v40 == "WalkSpeed" then
                        v38.Humanoid.WalkSpeed = v43;
                    else
                        v42 = v38.Config:FindFirstChild(v40);
                        if not v42 then
                            warn("Monster type " .. v35 .. " has no stat config for " .. tostring(v40));
                        end;
                        v42.Value = v43;
                    end;
                end;
            end;
        end;
        if v37.AggroDist and type(v37.AggroDist) == "function" then
            v38.AggroDist.Value = v37.AggroDist(v36 or 1);
        end;
        return v38;
    end;
end;
v0.MakeLoot = function(v44, v45, v46) --[[ Line: 318 ]] --[[ Name: MakeLoot ]]
    -- upvalues: v0 (copy)
    local v47 = v0.Get(v44);
    if not v47 then
        return {};
    else
        local v48 = nil;
        v48 = if v45 and v47.FirstLoot then v47.FirstLoot else v47.Loot;
        if type(v48) == "function" then
            v48 = v48(v46);
        end;
        if not v48 then
            return {};
        else
            local v49 = {};
            for _, v51 in ipairs(v48) do
                local v52 = {};
                for v53, v54 in pairs(v51) do
                    v52[v53] = v54;
                end;
                v52.Alert = true;
                if v52.Category == "Honey" then
                    v52.Logged = true;
                end;
                v52.Source = v44;
                table.insert(v49, v52);
            end;
            return v49;
        end;
    end;
end;
v0.GetTypes = function() --[[ Line: 354 ]] --[[ Name: GetTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.CalculateBattlePoints = function(v55) --[[ Line: 357 ]] --[[ Name: CalculateBattlePoints ]]
    -- upvalues: v1 (copy)
    local v56 = 0;
    local l_Kills_0 = v55.Totals.Kills;
    for v58, v59 in pairs(l_Kills_0) do
        local v60 = v1[v58];
        if v60 then
            v56 = v56 + v59 * v60.BattlePoints;
        end;
    end;
    return v56;
end;
return v0;
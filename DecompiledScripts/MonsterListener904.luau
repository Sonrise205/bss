local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.AlertBoxes);
local v3 = require(game.ReplicatedStorage.ClientStatCache);
local v4 = require(game.ReplicatedStorage.ClientScripts.MonsterTimers);
local v5 = require(game.ReplicatedStorage.Gui.MonsterGui);
local v6 = require(game.ReplicatedStorage.Gui.QuestMenu);
local _ = function(_) --[[ Line: 16 ]] --[[ Name: checkSpawnerCooldown ]]
    -- upvalues: v3 (copy)
    local _ = v3:Get();
end;
v1.ClientListen("ServerMonsterEvent", function(v10) --[[ Line: 25 ]]
    -- upvalues: v3 (copy), v4 (copy), v6 (copy), v5 (copy)
    if v10.Action == "Kill" then
        local l_MonsterType_0 = v10.MonsterType;
        local v12 = v10.Amount or 1;
        local v13 = v3:Get({
            "Totals", 
            "Kills", 
            l_MonsterType_0
        });
        if v13 == nil then
            v13 = 0;
        end;
        v13 = v13 + v12;
        v3:Set({
            "Totals", 
            "Kills", 
            l_MonsterType_0
        }, v13);
        local l_Spawner_0 = v10.Spawner;
        if l_Spawner_0 then
            local l_KillTime_0 = v10.KillTime;
            v3:Set({
                "MonsterTimes", 
                l_Spawner_0
            }, l_KillTime_0);
            v4.UpdateSpawner(l_Spawner_0);
        end;
        v6.Update();
        require(game.ReplicatedStorage.Gui.BadgeMenu).Update();
        if require(game.ReplicatedStorage.MonsterTypes).Get(l_MonsterType_0).UpdateGatesOnKill then
            local v16 = require(game.ReplicatedStorage.GateManager);
            v16.UpdateGateColors();
            if l_Spawner_0 then
                spawn(function() --[[ Line: 69 ]]
                    -- upvalues: l_Spawner_0 (copy), v16 (copy)
                    local v17 = require(game.ReplicatedStorage.ClientMonsterTools).GetSpawnerCooldown(l_Spawner_0);
                    if not v17 then
                        return;
                    else
                        wait(v17 + 2);
                        v16.UpdateGateColors();
                        return;
                    end;
                end);
                return;
            end;
        end;
    elseif v10.Action == "Damage" then
        local l_Target_0 = v10.Target;
        local l_FlyingEntityID_0 = v10.FlyingEntityID;
        if l_FlyingEntityID_0 then
            local v20 = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(l_FlyingEntityID_0);
            if v20 then
                l_Target_0 = v20.Part;
                if not l_Target_0 then
                    print("Flying Entity doesn't have a part");
                end;
            end;
        end;
        local v21 = require(game.ReplicatedStorage.ParticleTools);
        local v22 = v10.Amount or v10.Text;
        if not l_Target_0 then
            return;
        else
            v21:MakeDamageText(l_Target_0, v22, v10.Critical, true, v10.SuperCrit);
            return;
        end;
    elseif v10.Action == "RefreshCooldowns" then
        v3:Set("MonsterTimes", v10.MonsterTimes);
        if v10.CooldownReduction then
            v4.SetCooldownReduction(v10.CooldownReduction);
        else
            v4.Init();
        end;
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        return;
    elseif v10.Action == "GateMonsterRespawn" then
        return;
    elseif v10.Action == "DestroyModel" then
        local l_Model_0 = v10.Model;
        if not l_Model_0.Parent then
            return;
        else
            local _ = v10.FlyingEntityID;
            l_Model_0:Destroy();
            return;
        end;
    elseif v10.Action == "CreateGui" then
        v5.Create(v10.MonsterInfo);
        return;
    elseif v10.Action == "UpdateGui" then
        v5.CacheChanges(v10.MonsterInfo);
    end;
end);
local v25 = {};
v1.ClientListen("MonsterHackEvent", function(v26) --[[ Line: 191 ]]
    -- upvalues: v25 (copy)
    local l_MonsterID_0 = v26.MonsterID;
    local l_FlyingEntityID_2 = v26.FlyingEntityID;
    local l_Model_1 = v26.Model;
    local l_Dur_0 = v26.Dur;
    local v31 = nil;
    if l_FlyingEntityID_2 then
        local v32 = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(l_FlyingEntityID_2);
        if v32 then
            v31 = v32.Part;
        end;
    else
        v31 = l_Model_1:FindFirstChild("Head") or l_Model_1:FindFirstChild("PrimaryPart");
    end;
    if not v31 then
        return;
    else
        local v33 = v25[l_MonsterID_0];
        local v34 = require(game.ReplicatedStorage.GlitchFX);
        if v26.SrcPos then
            require(game.ReplicatedStorage.ParticleTools):MakeGlichTrail(v26.SrcPos, v31.Position, 0.25);
        end;
        if not v33 then
            v33 = {
                EndTime = time() + l_Dur_0, 
                Gui = script.StatusGui:Clone()
            };
            v25[l_MonsterID_0] = v33;
            v33.Gui.HackedImage.Visible = true;
            local l_Attachment_0 = Instance.new("Attachment");
            l_Attachment_0.Name = "StatusGuiAttach";
            v33.Gui.Parent = l_Attachment_0;
            l_Attachment_0.Parent = v31;
            wait();
            local l_HackedImg_0 = v33.Gui:FindFirstChild("HackedImg");
            if l_HackedImg_0 then
                v34.GlitchImageGui(l_HackedImg_0);
            end;
            local function v37(v38) --[[ Line: 250 ]] --[[ Name: updateStatus ]]
                -- upvalues: v33 (ref), l_Attachment_0 (copy), v25 (ref), l_MonsterID_0 (copy), v37 (copy)
                wait(v38);
                local v39 = time();
                if v33.EndTime <= v39 then
                    l_Attachment_0:Destroy();
                    v25[l_MonsterID_0] = nil;
                    return;
                else
                    local v40 = v33.EndTime - v39;
                    v37(v40);
                    return;
                end;
            end;
            wait(l_Dur_0);
            local v41 = time();
            if v33.EndTime <= v41 then
                l_Attachment_0:Destroy();
                v25[l_MonsterID_0] = nil;
            else
                v37(v33.EndTime - v41);
            end;
            return;
        else
            v33.EndTime = v33.EndTime + l_Dur_0;
            local l_HackedImg_1 = v33.Gui:FindFirstChild("HackedImg");
            if l_HackedImg_1 then
                v34.GlitchImageGui(l_HackedImg_1);
            end;
            return;
        end;
    end;
end);
return v0;
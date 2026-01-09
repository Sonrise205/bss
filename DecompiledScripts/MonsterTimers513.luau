local v0 = {};
local v1 = require(game.ReplicatedStorage.ClientStatCache);
local v2 = require(game.ReplicatedStorage.MonsterTypes);
local v3 = require(game.ReplicatedStorage.TimeString);
v1:OnRefresh(function() --[[ Line: 11 ]]
    -- upvalues: v0 (copy)
    v0.Init();
end);
local v4 = {};
local v5 = {};
local v6 = {};
local v7 = {};
local v8 = {};
local v9 = game:GetService("ReplicatedStorage"):WaitForChild("TimerGui"):Clone();
local l_MonsterSpawners_0 = game:GetService("Workspace"):WaitForChild("MonsterSpawners");
for _, v12 in ipairs(l_MonsterSpawners_0:GetChildren()) do
    local l_TimerAttachment_0 = v12:FindFirstChild("TimerAttachment");
    if l_TimerAttachment_0 == nil then
        l_TimerAttachment_0 = Instance.new("Attachment");
        l_TimerAttachment_0.Parent = v12;
        l_TimerAttachment_0.Position = Vector3.new(0, 10, 0, 0);
    end;
    local v14 = v9:Clone();
    v14.Parent = l_TimerAttachment_0;
    v14.TimerLabel.Visible = false;
    v5[v12.Name] = v14.TimerLabel;
    v6[v12.Name] = v2.Get(v12.MonsterType.Value).Stats.RespawnCooldown;
    v7[v12.Name] = v12.MonsterType.Value;
    table.insert(v4, v12.Name);
end;
local v15 = 0;
v0.SetCooldownReduction = function(v16) --[[ Line: 56 ]] --[[ Name: SetCooldownReduction ]]
    -- upvalues: v15 (ref), v0 (copy)
    if v15 == v16 then
        return;
    else
        v15 = v16;
        v0.Init();
        return;
    end;
end;
v0.UpdateSpawner = function(v17) --[[ Line: 65 ]] --[[ Name: UpdateSpawner ]]
    -- upvalues: v5 (copy), v1 (copy), v6 (copy), v15 (ref), v3 (copy), v7 (copy), v8 (ref)
    local v18 = v5[v17];
    local v19 = v1:Get({
        "MonsterTimes", 
        v17
    });
    local v20 = math.floor((require(game.ReplicatedStorage.OsTime)()));
    if v19 == nil then
        v19 = 0;
    end;
    local v21 = v6[v17];
    if v15 > 0 then
        v21 = v21 * (1 - v15);
    end;
    local v22 = v20 - v19;
    if v21 <= v22 then
        v18.Visible = false;
        return false;
    else
        local v23 = v3(v21 - v22);
        v23 = v7[v17] .. ": " .. v23;
        v18.Visible = true;
        v18.Text = v23;
        local v24 = false;
        for _, v26 in ipairs(v8) do
            if v26 == v17 then
                v24 = true;
                break;
            end;
        end;
        if not v24 then
            table.insert(v8, v17);
        end;
        return true;
    end;
end;
v0.Update = function() --[[ Line: 114 ]] --[[ Name: Update ]]
    -- upvalues: v8 (ref), v0 (copy)
    local l_v8_0 = v8;
    v8 = {};
    for _, v29 in ipairs(l_v8_0) do
        v0.UpdateSpawner(v29);
    end;
end;
v0.Init = function() --[[ Line: 124 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy), v0 (copy)
    for _, v31 in ipairs(v4) do
        v0.UpdateSpawner(v31);
    end;
end;
return v0;
local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.Quests);
local v3 = require(game.ReplicatedStorage.ClientStatCache);
local v4 = require(game.ReplicatedStorage.AlertBoxes);
local v5 = require(game.ReplicatedStorage.NPCs);
local v6 = {};
local v7 = false;
local function _() --[[ Line: 13 ]] --[[ Name: calibrate ]]
    -- upvalues: v7 (ref), v5 (copy)
    if v7 then
        return;
    else
        v7 = true;
        wait(0.05);
        v5.UpdateAlerts();
        v7 = false;
        return;
    end;
end;
v6.Complete = function(v9, v10, v11) --[[ Line: 22 ]]
    -- upvalues: v3 (copy), v2 (copy), v4 (copy)
    if v10 then
        v3:Set("Quests", v10);
    end;
    for _, v13 in ipairs(v9) do
        local v14 = v2:Get(v13);
        if v14 then
            local v15 = v14.DisplayName or v13;
            if type(v15) == "function" then
                v15 = v15(v3.WaitUntilLoad(), true);
            end;
            local v16 = nil;
            local v17 = "\"" .. v15 .. "\" Complete!";
            if v14.Theme then
                if v14.Theme == "EggHunt" then
                    v16 = "EggHunt";
                    v17 = "\240\159\144\163 " .. v17 .. " \240\159\144\163";
                elseif v14.Theme == "Xmas" then
                    v16 = "Festive2";
                    v17 = "\240\159\142\132 " .. v17 .. " \240\159\142\132";
                end;
            end;
            v4:Push(v17, nil, v16);
            if not v14.Theme or v14.Theme ~= "Xmas" then
                script.SoundEnd:Play();
            end;
            if v14.ClientOnComplete then
                v14.ClientOnComplete();
            end;
        end;
    end;
    if v11 then
        require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(v11);
    end;
end;
v6.Received = function(v18) --[[ Line: 85 ]]
    -- upvalues: v2 (copy), v3 (copy), v4 (copy)
    for _, v20 in ipairs(v18) do
        local v21 = v2:Get(v20);
        if v21 then
            local v22 = v21.DisplayName or v20;
            if type(v22) == "function" then
                v22 = v22(v3:Get());
            end;
            local v23 = "Quest received: \"" .. v22 .. "\"";
            local v24 = nil;
            if v21.Theme then
                if v21.Theme == "EggHunt" then
                    v24 = "EggHunt";
                    v23 = "\240\159\144\163 " .. v23 .. " \240\159\144\163";
                elseif v21.Theme == "Xmas" then
                    v24 = "Festive";
                    v23 = "\240\159\142\132 " .. v23 .. " \240\159\142\132";
                end;
            end;
            v4:Push(v23, nil, v24);
            require(game.ReplicatedStorage.Gui.QuestMenu).Alert();
            if not v21.Theme or v21.Theme ~= "Xmas" then
                script.SoundStart:Play();
            end;
            if v21 and v21.ClientOnStart then
                v21.ClientOnStart();
            end;
        end;
    end;
end;
v1.ClientListen("ServerQuestEvent", function(v25, v26, v27, v28, v29) --[[ Line: 142 ]]
    -- upvalues: v3 (copy), v6 (copy), v7 (ref), v5 (copy)
    v3:Set({
        "Quests"
    }, v27);
    if v28 then
        v3:Set({
            "Totals", 
            "QuestPoolCounts"
        }, v28);
    end;
    local v30 = v6[v25];
    if v30 then
        v30(v26, v27, v29);
    end;
    require(game.ReplicatedStorage.Gui.QuestMenu).Update();
    require(game.ReplicatedStorage.Gui.BadgeMenu).Update(true);
    if v7 then
        return;
    else
        v7 = true;
        wait(0.05);
        v5.UpdateAlerts();
        v7 = false;
        return;
    end;
end);
return v0;
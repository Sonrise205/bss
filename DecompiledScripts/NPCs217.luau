local v0 = {};
local v1 = require(game.ReplicatedStorage.Quests);
local v2 = require(game.ReplicatedStorage.ClientStatCache);
local v3 = require(game.ReplicatedStorage.Events);
local v4 = {};
local v5 = {};
v0.Make = function(v6) --[[ Line: 14 ]] --[[ Name: Make ]]
    -- upvalues: v5 (copy), v1 (copy), v4 (copy)
    local v7 = {
        Name = v6, 
        Model = nil, 
        Alert = nil, 
        Expiration = nil, 
        Events = {}, 
        OverrideEvents = {}
    };
    local v8 = nil;
    v7.AddEvent = function(_, v10) --[[ Line: 27 ]] --[[ Name: AddEvent ]]
        -- upvalues: v5 (ref), v1 (ref), v6 (copy), v7 (copy), v8 (ref)
        if not v10.Type then
            if v10.Quest then
                v10.Type = "Single Quest";
            elseif v10.QuestPool then
                v10.Type = "Repeat Quest";
            else
                v10.Type = "Repeat Dialogue";
            end;
        end;
        if v10.Type == "Options" then
            for _, v12 in ipairs(v10.Options) do
                if v12.ActionTag then
                    local v13 = {
                        Requirements = v12.Requirements, 
                        Action = v12.Action
                    };
                    v5[v12.ActionTag] = v13;
                end;
            end;
        elseif v10.Type == "Dialogue" then
            if v10.Start and v10.Start.ActionTag then
                local v14 = {
                    Requirements = v10.Start.Requirements, 
                    Action = v10.Start.Action
                };
                v5[v10.Start.ActionTag] = v14;
            end;
        elseif v10.Type == "Repeat Dialogue" and v10.Ongoing and v10.Ongoing.ActionTag then
            local v15 = {
                Requirements = v10.Ongoing.Requirements, 
                Action = v10.Ongoing.Action
            };
            v5[v10.Ongoing.ActionTag] = v15;
        end;
        if v10.Quest then
            if type(v10.Quest) == "string" then
                local v16 = v1:Get(v10.Quest);
                if not v16 then
                    error("npc " .. v6 .. " references nil quest " .. v10.Quest);
                end;
                v16.NPC = v7.Name;
                v8 = v10.Quest;
            else
                local l_Quest_0 = v10.Quest;
                if not l_Quest_0.Requirements then
                    if not v8 then
                        l_Quest_0.Requirements = {};
                    else
                        l_Quest_0.Requirements = {
                            {
                                Type = "Completed Quests", 
                                Quests = {
                                    v8
                                }
                            }
                        };
                    end;
                end;
                if v10.StartReqs then
                    for _, v19 in ipairs(v10.StartReqs) do
                        table.insert(l_Quest_0.Requirements, v19);
                    end;
                end;
                l_Quest_0.NPC = v7.Name;
                v1:Create(l_Quest_0);
                v10.Quest = l_Quest_0.Name;
                v8 = l_Quest_0.Name;
            end;
        end;
        table.insert(v7.Events, v10);
    end;
    v7.AddOverrideEvent = function(_, v21) --[[ Line: 155 ]] --[[ Name: AddOverrideEvent ]]
        -- upvalues: v5 (ref), v1 (ref), v6 (copy), v7 (copy)
        if not v21.Type then
            if v21.Quest then
                v21.Type = "Single Quest";
            elseif v21.QuestPool then
                v21.Type = "Repeat Quest";
            else
                v21.Type = "Repeat Dialogue";
            end;
        end;
        if v21.Type == "Options" then
            for _, v23 in ipairs(v21.Options) do
                if v23.ActionTag then
                    local v24 = {
                        Requirements = v23.Requirements, 
                        Action = v23.Action
                    };
                    v5[v23.ActionTag] = v24;
                end;
            end;
        elseif v21.Type == "Dialogue" then
            if v21.Start and v21.Start.ActionTag then
                local v25 = {
                    Requirements = v21.Start.Requirements, 
                    Action = v21.Start.Action
                };
                v5[v21.Start.ActionTag] = v25;
            end;
        elseif v21.Type == "Repeat Dialogue" and v21.Ongoing and v21.Ongoing.ActionTag then
            local v26 = {
                Requirements = v21.Ongoing.Requirements, 
                Action = v21.Ongoing.Action
            };
            v5[v21.Ongoing.ActionTag] = v26;
        end;
        if v21.Quest then
            if type(v21.Quest) == "string" then
                if not v1:Get(v21.Quest) then
                    error("npc " .. v6 .. " references nil quest " .. v21.Quest);
                end;
            else
                local l_Quest_1 = v21.Quest;
                if not l_Quest_1.Requirements then
                    l_Quest_1.Requirements = {};
                end;
                if v21.StartReqs then
                    for _, v29 in ipairs(v21.StartReqs) do
                        table.insert(l_Quest_1.Requirements, v29);
                    end;
                end;
                l_Quest_1.NPC = v7.Name;
                local _, _ = pcall(function() --[[ Line: 244 ]]
                    -- upvalues: v1 (ref), l_Quest_1 (copy)
                    v1:Create(l_Quest_1);
                end);
                v21.Quest = l_Quest_1.Name;
            end;
        end;
        table.insert(v7.OverrideEvents, v21);
    end;
    v4[v6] = v7;
    return v7;
end;
local v32 = v0.Make("Black Bear");
require(script.BlackBearInit)(v32);
local v33 = v0.Make("Panda Bear");
require(script.PandaBearInit)(v33);
require(script.BrownBearInit)(v0.Make("Brown Bear"));
require(script.BrownBearInitOld)(v0.Make("Brown Bear Old"));
require(script.PolarBearInit)(v0.Make("Polar Bear"));
local v34 = v0.Make("Science Bear");
require(script.ScienceBearInit)(v34);
local v35 = v0.Make("Mother Bear");
require(script.MotherBearInit)(v35);
local v36 = v0.Make("Spirit Bear");
require(script.SpiritBearInit)(v36);
local v37 = v0.Make("Onett");
require(script.Onett1Init)(v37);
require(script.DapperBearInit)(v0.Make("Dapper Bear"));
require(script.SunBearInit)(v0.Make("Sun Bear"));
require(script.GummyBearInit)(v0.Make("Gummy Bear"));
require(script.SunBear2Init)(v0.Make("Sun Bear 2"));
require(script.BeeBearInit)(v0.Make("Bee Bear"));
require(script.SunBear3Init)(v0.Make("Sun Bear 3"));
require(script.BeeBear2Init)(v0.Make("Bee Bear 2"));
require(script.SunBear4Init)(v0.Make("Sun Bear 4"));
require(script.BeeBear3Init)(v0.Make("Bee Bear 3"));
require(script.GummyBear2Init)(v0.Make("Gummy Bear 2"));
require(script.BeeBear4Init)(v0.Make("Bee Bear 4"));
require(script.BeeBear5Init)(v0.Make("Bee Bear 5"));
require(script.BeeBear6Init)(v0.Make("Bee Bear 6"));
require(script.SunBear5Init)(v0.Make("Sun Bear 5"));
require(script.BeeBear7Init)(v0.Make("Bee Bear 7"));
require(script.BeeBear2025Init)(v0.Make("Bee Bear 2025"));
require(script.BubbleBeeMan5Init)(v0.Make("Bubble Bee Man 5"));
require(script.RileyBeeInit)(v0.Make("Riley Bee"));
require(script.BuckoBeeInit)(v0.Make("Bucko Bee"));
require(script.HoneyBeeInit)(v0.Make("Honey Bee"));
require(script.StickBugInit)(v0.Make("Stick Bug"));
require(script.RoboBearInit)(v0.Make("Robo Bear"));
local v38 = v0.Make("Ant Challenge Info");
require(script.AntChallengeSignInit)(v38);
local v39 = v0.Make("Egg Hunt Info");
require(script.EggHuntInfoInit)(v39);
require(script.WindShrineInit)(v0.Make("Wind Shrine"));
local function v42(v40) --[[ Line: 410 ]] --[[ Name: findNpcParts ]]
    local l_FirstChild_0 = game:GetService("Workspace"):WaitForChild("NPCs"):FindFirstChild(v40.Name);
    if not l_FirstChild_0 then
        v40.Model = nil;
        v40.Alert = nil;
        return;
    else
        v40.Model = l_FirstChild_0;
        if l_FirstChild_0:FindFirstChild("Platform") then
            v40.Alert = l_FirstChild_0.Platform.AlertPos.AlertGui.ImageLabel;
            return;
        else
            v40.Alert = nil;
            return;
        end;
    end;
end;
local _ = function() --[[ Line: 436 ]] --[[ Name: findAllNpcParts ]]
    -- upvalues: v4 (copy), v42 (copy)
    for _, v44 in pairs(v4) do
        v42(v44);
    end;
end;
v0.Get = function(v46) --[[ Line: 449 ]] --[[ Name: Get ]]
    -- upvalues: v4 (copy)
    return v4[v46];
end;
v0.GetEventPhase = function(v47, v48) --[[ Line: 454 ]] --[[ Name: GetEventPhase ]]
    if v48 == nil then
        return nil, nil;
    else
        local v49 = v48.NPCs[v47];
        if v49 == nil then
            v49 = {
                Event = 1, 
                Phase = "Start"
            };
        end;
        return v49.Event, v49.Phase;
    end;
end;
v0.ReresolveEventPhase = function(v50, v51) --[[ Line: 469 ]] --[[ Name: ReresolveEventPhase ]]
    -- upvalues: v0 (copy)
    local v52, v53 = v0.UpdateEventPhase(v50, v51, 1, "Start", true);
    return v52, v53;
end;
v0.SetEventPhase = function(v54, v55, v56, v57) --[[ Line: 479 ]] --[[ Name: SetEventPhase ]]
    v55.NPCs[v54] = {
        Event = v56, 
        Phase = v57
    };
end;
v0.UpdateEventPhase = function(v58, v59, v60, v61, v62) --[[ Line: 484 ]] --[[ Name: UpdateEventPhase ]]
    -- upvalues: v0 (copy), v1 (copy)
    local v63 = v0.Get(v58).Events[v60];
    if not v63 then
        print("no eventData for npc " .. tostring(v58) .. " event " .. tostring(v60));
        return v60, "Unready";
    else
        local l_Type_0 = v63.Type;
        if l_Type_0 == "Single Quest" then
            local l_Quest_2 = v63.Quest;
            if v1:FlaggedComplete(l_Quest_2, v59) then
                return v0.UpdateEventPhase(v58, v59, v60 + 1, "Start");
            elseif v1:GetActiveData(l_Quest_2, v59) == nil then
                if v1:CheckRequirements(l_Quest_2, v59) then
                    return v60, "Start";
                else
                    return v60, "Unready";
                end;
            elseif v1:CanComplete(l_Quest_2, v59) then
                return v60, "Finish";
            else
                return v60, "Ongoing";
            end;
        elseif l_Type_0 == "Repeat Quest" then
            local l_QuestPool_0 = v63.QuestPool;
            local _ = v63.Cooldown;
            local l_v1_PoolState_0, v69, _ = v1:GetPoolState(l_QuestPool_0, v59);
            if v69 == "Unqualified" then
                return v60, "Unready";
            elseif v69 == "Cooldown" then
                return v60, "Cooldown";
            elseif v69 == "New" then
                return v60, "Start";
            elseif v1:CanComplete(l_v1_PoolState_0, v59) then
                return v60, "Finish";
            else
                return v60, "Ongoing";
            end;
        elseif l_Type_0 == "Dialogue" then
            if v61 == "Start" and not v62 then
                return v60, "Ongoing";
            else
                return v60 + 1, "Start";
            end;
        elseif l_Type_0 == "Options" then
            local v71 = require(game.ReplicatedStorage.StatTools);
            if v63.FinishReqs and v71.CheckReqs(v59, v63.FinishReqs) then
                return v0.UpdateEventPhase(v58, v59, v60 + 1, "Start");
            elseif v63.StartReqs and not v71.CheckReqs(v59, v63.StartReqs) then
                return v60, "Unready";
            else
                return v60, "Start";
            end;
        elseif l_Type_0 == "Repeat Dialogue" then
            return v60, "Ongoing";
        else
            return;
        end;
    end;
end;
v0.GetNextEventPhase = function(v72, v73) --[[ Line: 598 ]] --[[ Name: GetNextEventPhase ]]
    -- upvalues: v0 (copy)
    local v74, v75 = v0.GetEventPhase(v72, v73);
    return v0.UpdateEventPhase(v72, v73, v74, v75);
end;
v0.ResolveEventPhase = function(v76) --[[ Line: 603 ]] --[[ Name: ResolveEventPhase ]]
    -- upvalues: v2 (copy), v0 (copy), v3 (copy)
    local v77 = v2:Get();
    local v78, v79 = v0.GetEventPhase(v76, v77);
    local v80, v81 = v0.UpdateEventPhase(v76, v77, v78, v79);
    if v80 ~= v78 or v81 ~= v79 then
        v0.SetEventPhase(v76, v77, v80, v81);
        v3.ClientCall("UpdatePlayerNPCState", v76, v80, v81);
    end;
    return v80, v81;
end;
v0.ResolveOverrideEvent = function(v82, v83) --[[ Line: 626 ]] --[[ Name: ResolveOverrideEvent ]]
    -- upvalues: v0 (copy), v2 (copy), v1 (copy)
    local v84 = v0.Get(v82);
    if #v84.OverrideEvents <= 0 then
        return nil;
    else
        local v85 = v2:Get();
        local v86 = require(game.ReplicatedStorage.StatTools);
        for _, v88 in ipairs(v84.OverrideEvents) do
            if v88 ~= v83 and not v86.CheckReqs(v85, v88.FinishReqs) then
                local v89 = true;
                if v88.StartReqs ~= nil then
                    v89 = v86.CheckReqs(v85, v88.StartReqs);
                end;
                if v89 then
                    if v88.Type == "Single Quest" then
                        local l_Quest_3 = v88.Quest;
                        local v91 = v1:Get(l_Quest_3);
                        if v91 and not v91.Hidden and not v1:FlaggedComplete(l_Quest_3, v85) then
                            if v1:GetActiveData(l_Quest_3, v85) == nil then
                                if v1:CheckRequirements(l_Quest_3, v85) then
                                    return v88, "Start";
                                end;
                            elseif v1:CanComplete(l_Quest_3, v85) then
                                return v88, "Finish";
                            end;
                        end;
                    else
                        return v88, "Start";
                    end;
                end;
            end;
        end;
        return nil;
    end;
end;
v0.GetAlertType = function(v92, v93) --[[ Line: 730 ]] --[[ Name: GetAlertType ]]
    -- upvalues: v0 (copy)
    local v94, v95 = v0.GetNextEventPhase(v92, v93);
    local v96 = v0.Get(v92).Events[v94];
    if v95 == "Finish" then
        return "Exclamation";
    else
        local v97, v98 = v0.ResolveOverrideEvent(v92);
        if v97 and v97.Type == "Single Quest" then
            if v98 == "Start" or v98 == "Finish" then
                return "Exclamation";
            elseif v97.Ongoing then
                return nil;
            end;
        end;
        if not v96 then
            print("there is no event for name " .. tostring(v92) .. " event " .. tostring(v94), debug.traceback());
            return nil;
        else
            if v96.Type == "Single Quest" then
                if v95 == "Start" or v95 == "Finish" then
                    return "Exclamation";
                end;
            elseif v96.Type == "Repeat Quest" and (v95 == "Start" or v95 == "Finish") then
                return "Exclamation";
            end;
            return nil;
        end;
    end;
end;
v0.GetOptionActionByTag = function(v99) --[[ Line: 780 ]] --[[ Name: GetOptionActionByTag ]]
    -- upvalues: v5 (copy)
    return v5[v99];
end;
v0.UpdateAlerts = function(v100) --[[ Line: 792 ]] --[[ Name: UpdateAlerts ]]
    -- upvalues: v4 (copy), v42 (copy), v2 (copy), v0 (copy), v3 (copy)
    for _, v102 in pairs(v4) do
        v42(v102);
    end;
    if game:GetService("Players").LocalPlayer == nil then
        return;
    else
        local v103 = v2:Get();
        for v104, v105 in pairs(v4) do
            if v100 then
                local v106, _ = v0.GetEventPhase(v104, v103);
                local v108, v109 = v0.ReresolveEventPhase(v104, v103);
                if type(v108) ~= "string" and type(v106) ~= "string" and v106 ~= nil and v108 ~= nil and v108 < v106 then
                    v0.SetEventPhase(v104, v103, v108, v109);
                    v3.ClientCall("UpdatePlayerNPCState", v104, v108, v109);
                end;
            end;
            if v105.Alert ~= nil then
                if v0.GetAlertType(v104, v103) == nil then
                    v105.Alert.ImageTransparency = 1;
                else
                    v105.Alert.ImageTransparency = 0;
                end;
            end;
        end;
        return;
    end;
end;
return v0;
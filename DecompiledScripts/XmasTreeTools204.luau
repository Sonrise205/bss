local v0 = {};
local v1 = require(game.ReplicatedStorage.XmasOrnamentTypes);
local v2 = nil;
local v3 = false;
local v4 = nil;
v0.Init = function() --[[ Line: 18 ]] --[[ Name: Init ]]
    -- upvalues: v3 (ref), v2 (ref), v4 (ref)
    if v3 then
        return;
    else
        v3 = true;
        v2 = script.TreePointer.Value;
        v4 = {};
        if not v2 then
            return;
        else
            local l_WorldPosition_0 = v2:WaitForChild("AttachCenter").WorldPosition;
            local _ = (v2:WaitForChild("AttachFront").WorldPosition - l_WorldPosition_0).Unit;
            for v7 = 1, 17 do
                local l_v2_FirstChild_0 = v2:FindFirstChild("Slot" .. v7);
                if not l_v2_FirstChild_0 then
                    error("no slot attach " .. v7 .. " for tree");
                end;
                local v9 = {};
                local l_WorldPosition_1 = l_v2_FirstChild_0.WorldPosition;
                local v11 = l_WorldPosition_1 - l_WorldPosition_0;
                local v12 = l_WorldPosition_1 + Vector3.new(v11.X, 0, v11.Z).Unit * 12;
                v9.SlotCFrame = CFrame.new(l_WorldPosition_1, v12);
                v9.CamCFrame = CFrame.new(v12, l_WorldPosition_1);
                v4[v7] = v9;
            end;
            return;
        end;
    end;
end;
v0.Init();
v0.GetTree = function() --[[ Line: 69 ]] --[[ Name: GetTree ]]
    -- upvalues: v0 (copy), v2 (ref)
    v0.Init();
    return v2;
end;
v0.GetSlots = function() --[[ Line: 78 ]] --[[ Name: GetSlots ]]
    -- upvalues: v0 (copy), v4 (ref)
    v0.Init();
    return v4;
end;
v0.PlaceModelAtSlot = function(v13, v14) --[[ Line: 101 ]] --[[ Name: PlaceModelAtSlot ]]
    -- upvalues: v4 (ref), v2 (ref)
    local v15 = v4[v14];
    v13:SetPrimaryPartCFrame(v15.SlotCFrame);
    v13.Parent = v2;
    v15.Model = v13;
end;
v0.RemoveModelAtSlot = function(_, v17) --[[ Line: 113 ]] --[[ Name: RemoveModelAtSlot ]]
    -- upvalues: v4 (ref)
    local v18 = v4[v17];
    if v18.Model then
        v18.Model:Destroy();
        v18.Model = nil;
    end;
end;
local v19 = {};
v0.FillOrnamentSlot = function(v20) --[[ Line: 126 ]] --[[ Name: FillOrnamentSlot ]]
    -- upvalues: v19 (copy), v1 (copy), v0 (copy)
    if v19[v20] then
        return;
    else
        v19[v20] = true;
        local v21 = script.DefaultOrnament:Clone();
        local v22 = v1.GetBySlotIndex(v20);
        if v22.Icon then
            v21.Part.Decal.Texture = v22.Icon;
        end;
        v0.PlaceModelAtSlot(v21, v20);
        return;
    end;
end;
local _ = require(game.ReplicatedStorage.BitFlags);
local v24 = require(game.ReplicatedStorage.StatReqs);
v0.StatsHasOrnament = function(v25, v26) --[[ Line: 158 ]] --[[ Name: StatsHasOrnament ]]
    -- upvalues: v1 (copy), v24 (copy)
    if not v25 then
        return false;
    else
        local v27 = v1.GetByName(v26).Source .. "Xmas2025";
        local v28 = {
            Type = "Have Flags", 
            Flags = {
                v27
            }
        };
        return v24.Check(v25, v28);
    end;
end;
v0.GiveStatsOrnament = function(v29, _) --[[ Line: 206 ]] --[[ Name: GiveStatsOrnament ]]
    if not v29 then
        return;
    else
        return v29.Ornaments;
    end;
end;
v0.StatsRemoveAllOrnaments = function(v31) --[[ Line: 233 ]] --[[ Name: StatsRemoveAllOrnaments ]]
    if not v31 then
        return;
    else
        v31.Ornaments = 0;
        return;
    end;
end;
v0.CountStatsOrnaments = function(v32) --[[ Line: 243 ]] --[[ Name: CountStatsOrnaments ]]
    -- upvalues: v1 (copy), v0 (copy)
    local v33 = v1.GetTypes();
    local v34 = 0;
    for v35, _ in pairs(v33) do
        if v0.StatsHasOrnament(v32, v35) then
            v34 = v34 + 1;
        end;
    end;
    return v34;
end;
v0.LocalPlayerHasOrnament = function(v37) --[[ Line: 279 ]] --[[ Name: LocalPlayerHasOrnament ]]
    -- upvalues: v0 (copy)
    local v38 = require(game.ReplicatedStorage.ClientStatCache):Get();
    return v0.StatsHasOrnament(v38, v37);
end;
v0.LocalCreateActiveOrnamentModels = function() --[[ Line: 287 ]] --[[ Name: LocalCreateActiveOrnamentModels ]]
    -- upvalues: v1 (copy), v0 (copy)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Main" then
        return;
    else
        local v39 = v1.GetTypes();
        for v40, v41 in pairs(v39) do
            if v0.LocalPlayerHasOrnament(v40) then
                v0.FillOrnamentSlot(v41.Slot);
            end;
        end;
        return;
    end;
end;
v0.LocalInit = function() --[[ Line: 318 ]] --[[ Name: LocalInit ]]
    -- upvalues: v0 (copy)
    v0.LocalCreateActiveOrnamentModels();
    v0.RemoveOpenedPresentLids();
end;
local v42 = {
    "Blinking", 
    "Confectionery", 
    "Crafty", 
    "Festive5", 
    "Intimidating", 
    "Mondo7", 
    "Mythic5", 
    "Playful", 
    "Restful", 
    "Ruby", 
    "Shiny", 
    "Stellar", 
    "Ticket"
};
v0.RemoveOpenedPresentLids = function() --[[ Line: 339 ]] --[[ Name: RemoveOpenedPresentLids ]]
    -- upvalues: v42 (copy)
    local v43 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v44 = require(game.ReplicatedStorage.StatReqs);
    local l_Toys_0 = game.Workspace.Toys;
    for _, v47 in ipairs(v42) do
        local l_l_Toys_0_FirstChild_0 = l_Toys_0:FindFirstChild(v47 .. " Gift Box");
        if l_l_Toys_0_FirstChild_0 then
            local l_HideRequirements_0 = require(l_l_Toys_0_FirstChild_0:FindFirstChild("HideRequirements"));
            if v44.Check(v43, l_HideRequirements_0) then
                local l_Lid_0 = l_l_Toys_0_FirstChild_0.Present:FindFirstChild("Lid");
                if l_Lid_0 then
                    l_Lid_0:Destroy();
                end;
            end;
        end;
    end;
end;
v0.LocalQuestCompleteAnimation = function(v51) --[[ Line: 381 ]] --[[ Name: LocalQuestCompleteAnimation ]]
    -- upvalues: v1 (copy)
    local v52 = v1.GetByName(v51);
    if not v52 then
        return;
    else
        game.ReplicatedStorage.NPCs.IgnoreNPCs.Value = true;
        print("ignore npcs: ", game.ReplicatedStorage.NPCs.IgnoreNPCs.Value);
        require(game.ReplicatedStorage.Activatables).HideButton();
        spawn(function() --[[ Line: 398 ]]
            -- upvalues: v52 (copy)
            wait(1);
            local v53 = require(game.ReplicatedStorage.LocalCameraTools);
            local v54 = v53.GetActiveCamState();
            local _ = require(game.ReplicatedStorage.Activatables);
            if v54 ~= "XmasTreeCutscene" then
                local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
                if not l_LocalPlayer_0 then
                    return nil;
                else
                    l_LocalPlayer_0.PlayerGui.Camera.Controllers.XmasTreeCutscene.ActiveSlot.Value = v52.Slot;
                    v53.SetActiveCamState("XmasTreeCutscene");
                end;
            end;
            game.ReplicatedStorage.NPCs.IgnoreNPCs.Value = false;
            print("ignore npcs: ", game.ReplicatedStorage.NPCs.IgnoreNPCs.Value);
        end);
        return;
    end;
end;
return v0;
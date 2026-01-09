local v0 = {};
require(game.ReplicatedStorage.Amulets).InitiateModels();
local v1 = {};
local v2 = Color3.fromRGB(38, 255, 31);
local function v8(v3) --[[ Line: 19 ]] --[[ Name: updateSupremeColors ]]
    -- upvalues: v2 (copy)
    local v4 = (tick() + (v3 or 0)) * 0.25;
    local v5 = (math.sin(v4 * 25 + 11.1) + 1) * 127.5;
    local v6 = (math.cos(v4 * 11.5213) + 1) * 127.5;
    local v7 = (math.sin(v4 * 6.1415) + 1) * 127.5;
    return (Color3.fromRGB(v5, v6, v7):Lerp(v2, 0.6));
end;
local function _(v9, v10) --[[ Line: 47 ]] --[[ Name: slotToOffset ]]
    local v11 = v9 - 1 + 0.5;
    return CFrame.Angles(0, 0, 3.1415 * (v11 / v10)) * Vector3.new(5, 0, 0, 0) + Vector3.new(0, 2, 0, 0);
end;
local function _(v13, v14) --[[ Line: 60 ]] --[[ Name: setAmuletGyro ]]
    if v13:FindFirstChild("Rotate") then
        v14 = v14 * v13.Rotate.Value;
    end;
    v13.PrimaryPart.BodyGyro.CFrame = v14;
end;
v0.Init = function() --[[ Line: 84 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    local v16 = require(game.ReplicatedStorage.Events);
    local v17 = {
        Create = v0.CreatePlayerAmulets, 
        Destroy = v0.DestroyForPlayer, 
        InitChar = v0.InitPlayerCharacter
    };
    v16.ClientListen("LocalAmuletEvent", function(v18, v19) --[[ Line: 94 ]]
        -- upvalues: v17 (copy)
        local v20 = v17[v18];
        if not v20 then
            return;
        else
            v20(unpack(v19));
            return;
        end;
    end);
    local v21 = require(game.ReplicatedStorage.UpdateLoop).new();
    v21:Register(10, game.ReplicatedStorage.LocalAmulets, "UpdateAnimation", true);
    v21:Register(20, game.ReplicatedStorage.LocalAmulets, "UpdateColors", true);
    v21:Run();
end;
v0.CreatePlayerAmulets = function(v22, v23) --[[ Line: 110 ]] --[[ Name: CreatePlayerAmulets ]]
    -- upvalues: v0 (copy), v1 (copy)
    v0.DestroyForPlayer(v22);
    local v24 = {};
    v1[v22] = v24;
    local v25 = require(game.ReplicatedStorage.Amulets);
    for v26, v27 in ipairs(v23) do
        local v28 = v25.CreateModel(v27);
        if v28 then
            v28.Parent = game.Workspace.Amulets;
            v24[v26] = v28;
        end;
    end;
    local l_Character_0 = v22.Character;
    local v30 = nil;
    if l_Character_0 then
        v30 = l_Character_0:GetPrimaryPartCFrame();
    end;
    if v30 then
        for v31, v32 in ipairs(v24) do
            local v33 = #v23;
            local v34 = v31 - 1 + 0.5;
            local v35 = v30:pointToWorldSpace(CFrame.Angles(0, 0, 3.1415 * (v34 / v33)) * Vector3.new(5, 0, 0, 0) + Vector3.new(0, 2, 0, 0));
            v32:SetPrimaryPartCFrame(CFrame.new(v35));
            v32.PrimaryPart.BodyPosition.Position = v35;
            if v32.PrimaryPart:FindFirstChild("ColorChange") then
                local v36 = math.random() * 4;
                local l_NumberValue_0 = Instance.new("NumberValue");
                l_NumberValue_0.Name = "ColorTimeOffset";
                l_NumberValue_0.Value = v36;
                l_NumberValue_0.Parent = v32;
            end;
        end;
    end;
end;
v0.DestroyForPlayer = function(v38) --[[ Line: 162 ]] --[[ Name: DestroyForPlayer ]]
    -- upvalues: v1 (copy)
    local v39 = v1[v38];
    if not v39 then
        return;
    else
        for _, v41 in ipairs(v39) do
            v41:Destroy();
        end;
        v1[v38] = nil;
        return;
    end;
end;
v0.InitPlayerCharacter = function(v42, v43) --[[ Line: 177 ]] --[[ Name: InitPlayerCharacter ]]
    -- upvalues: v1 (copy)
    local v44 = v1[v42];
    if v44 == nil or #v44 <= 0 then
        return;
    else
        if not v43 then
            v43 = v42.Character;
            if not v43 then
                return;
            end;
        end;
        if not v43.PrimaryPart then
            return;
        else
            local l_v43_PrimaryPartCFrame_0 = v43:GetPrimaryPartCFrame();
            for v46, v47 in ipairs(v44) do
                if v47.PrimaryPart then
                    local v48 = #v44;
                    local v49 = v46 - 1 + 0.5;
                    local v50 = l_v43_PrimaryPartCFrame_0:pointToWorldSpace(CFrame.Angles(0, 0, 3.1415 * (v49 / v48)) * Vector3.new(5, 0, 0, 0) + Vector3.new(0, 2, 0, 0));
                    v47:SetPrimaryPartCFrame(CFrame.new(v50));
                    v47.PrimaryPart.BodyPosition.Position = v50;
                    local l_l_v43_PrimaryPartCFrame_0_0 = l_v43_PrimaryPartCFrame_0;
                    if v47:FindFirstChild("Rotate") then
                        l_l_v43_PrimaryPartCFrame_0_0 = l_l_v43_PrimaryPartCFrame_0_0 * v47.Rotate.Value;
                    end;
                    v47.PrimaryPart.BodyGyro.CFrame = l_l_v43_PrimaryPartCFrame_0_0;
                end;
            end;
            return;
        end;
    end;
end;
v0.UpdatePlayerAnimation = function(v52) --[[ Line: 206 ]] --[[ Name: UpdatePlayerAnimation ]]
    -- upvalues: v1 (copy)
    local v53 = v1[v52];
    if v53 == nil or #v53 <= 0 then
        return;
    else
        local l_Character_1 = v52.Character;
        if not l_Character_1 or not l_Character_1.PrimaryPart then
            return;
        else
            local l_l_Character_1_PrimaryPartCFrame_0 = l_Character_1:GetPrimaryPartCFrame();
            for v56, v57 in ipairs(v53) do
                if v57.PrimaryPart then
                    local v58 = #v53;
                    local v59 = v56 - 1 + 0.5;
                    local v60 = l_l_Character_1_PrimaryPartCFrame_0:pointToWorldSpace(CFrame.Angles(0, 0, 3.1415 * (v59 / v58)) * Vector3.new(5, 0, 0, 0) + Vector3.new(0, 2, 0, 0));
                    local l_v57_PrimaryPartCFrame_0 = v57:GetPrimaryPartCFrame();
                    if math.abs(l_l_Character_1_PrimaryPartCFrame_0.Y - l_v57_PrimaryPartCFrame_0.Y) > 300 then
                        v57.PrimaryPart.CFrame = CFrame.new(v60);
                    end;
                    v57.PrimaryPart.BodyPosition.Position = v60;
                    v58 = l_l_Character_1_PrimaryPartCFrame_0;
                    if v57:FindFirstChild("Rotate") then
                        v58 = v58 * v57.Rotate.Value;
                    end;
                    v57.PrimaryPart.BodyGyro.CFrame = v58;
                end;
            end;
            return;
        end;
    end;
end;
v0.UpdatePlayerColors = function(v62) --[[ Line: 244 ]] --[[ Name: UpdatePlayerColors ]]
    -- upvalues: v1 (copy), v8 (copy)
    local v63 = v1[v62];
    if v63 == nil or #v63 <= 0 then
        return;
    else
        local l_Character_2 = v62.Character;
        if not l_Character_2 or not l_Character_2.PrimaryPart then
            return;
        else
            local _ = l_Character_2:GetPrimaryPartCFrame();
            for _, v67 in ipairs(v63) do
                if v67.PrimaryPart then
                    local l_ColorTimeOffset_0 = v67:FindFirstChild("ColorTimeOffset");
                    if l_ColorTimeOffset_0 then
                        v67.PrimaryPart.Color = v8(l_ColorTimeOffset_0.Value);
                    end;
                end;
            end;
            return;
        end;
    end;
end;
v0.UpdateAnimation = function() --[[ Line: 267 ]] --[[ Name: UpdateAnimation ]]
    -- upvalues: v0 (copy)
    local l_Players_0 = game:GetService("Players"):GetPlayers();
    for _, v71 in pairs(l_Players_0) do
        v0.UpdatePlayerAnimation(v71);
    end;
end;
v0.UpdateColors = function() --[[ Line: 278 ]] --[[ Name: UpdateColors ]]
    -- upvalues: v0 (copy)
    local l_Players_1 = game:GetService("Players"):GetPlayers();
    for _, v74 in pairs(l_Players_1) do
        v0.UpdatePlayerColors(v74);
    end;
end;
return v0;
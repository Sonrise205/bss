local v0 = {};
local l_Icon_0 = script:WaitForChild("Icon");
local l_Texture_0 = l_Icon_0.Texture;
local l_Color3_0 = l_Icon_0.Color3;
v0.Validate = function(v4) --[[ Line: 13 ]] --[[ Name: Validate ]]
    return v4.Type == "Beamstorm";
end;
v0.Sound = function(_) --[[ Line: 19 ]] --[[ Name: Sound ]]
    return script.Sound:Clone();
end;
local v6 = nil;
v6 = if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Main" then game.Workspace.Baseplate else workspace.ClassicMinigame.ClassicBaseplate;
local function v38(v7, v8, v9, v10) --[[ Line: 52 ]] --[[ Name: trigger ]]
    -- upvalues: v6 (ref)
    local v11 = require(game.ServerStorage.CollectorActions);
    local v12 = require(game.ReplicatedStorage.ParticleTools);
    local l_Debris_0 = game:GetService("Debris");
    v8 = v8 - Vector3.new(0, 2, 0, 0);
    local v14 = v8 - Vector3.new(30, 0, 30, 0);
    local l_Sound_0 = script.Sound;
    local l_Attachment_0 = Instance.new("Attachment");
    l_Attachment_0.Parent = v6;
    l_Attachment_0.Position = v8 - v6.Position;
    local v17 = script.InitSound:Clone();
    v17.Parent = l_Attachment_0;
    v17:Play();
    l_Debris_0:AddItem(l_Attachment_0, 5);
    local v18 = false;
    local v19 = 0;
    local v20 = nil;
    if v9 and v9.File then
        v20 = v9.File;
        if require(game.ReplicatedStorage.BeeStats).HasTrait(v20, "Gifted") then
            v19 = 1;
            v18 = true;
        end;
    end;
    local v21 = nil;
    local v22 = nil;
    if v18 then
        v22 = Color3.fromRGB(255, 255, 255);
        v21 = {
            Red = 2, 
            White = 2, 
            Blue = 2
        };
    else
        v22 = Color3.fromRGB(241, 253, 10);
        v21 = {
            Red = 2, 
            White = 3, 
            Blue = 2
        };
    end;
    local v23 = {
        "Beamstorm", 
        "Bee Ability", 
        "Event Bee Ability"
    };
    if v20 then
        local v24 = require(game.ReplicatedStorage.BeeStats).GetTags(v20);
        for _, v26 in ipairs(v24) do
            table.insert(v23, v26);
        end;
    end;
    if v10 then
        table.insert(v23, "Duped Ability");
    end;
    local function v35() --[[ Line: 131 ]] --[[ Name: fire ]]
        -- upvalues: v14 (copy), v11 (copy), v7 (copy), v21 (ref), v19 (ref), v23 (copy), v20 (ref), v12 (copy), v22 (ref), v6 (ref), l_Sound_0 (copy), l_Debris_0 (copy)
        local v27 = {
            Red = 1000, 
            White = 1000, 
            Blue = 1000
        };
        local v28 = math.random() * 60;
        local v29 = math.random() * 60;
        local v30 = v14 + Vector3.new(v28, 0, v29);
        local v31 = Vector3.new(v30.X, 300, v30.Z);
        v11.StampCollect(v7, v30, "Square1", v27, nil, nil, nil, v21, nil, nil, nil, "Beamstorm", nil, v19, nil, nil, v23, nil, nil, nil, v20);
        local _ = v12:MakeBeam(v31, v30 - Vector3.new(0, 4, 0, 0), v22, 0.5);
        local l_Attachment_1 = Instance.new("Attachment");
        l_Attachment_1.Parent = v6;
        l_Attachment_1.Position = v30 - v6.Position;
        local v34 = l_Sound_0:Clone();
        v34.Parent = l_Attachment_1;
        v34:Play();
        l_Debris_0:AddItem(l_Attachment_1, 2);
    end;
    local v36 = 25;
    if v9 and v9.File then
        v36 = v36 + (v9.File.Lvl - 1) * 2;
    end;
    for _ = 0, v36 do
        v35();
        wait(math.random() * 0.1);
    end;
end;
v0.Effect = function(v39, v40) --[[ Line: 175 ]] --[[ Name: Effect ]]
    -- upvalues: v38 (copy)
    spawn(function() --[[ Line: 177 ]]
        -- upvalues: v38 (ref), v40 (copy), v39 (copy)
        v38(v40.Player, v39.Pos, v39.Bee, v39.DupedAbility);
    end);
end;
v0.Description = function(_) --[[ Line: 183 ]] --[[ Name: Description ]]
    return "";
end;
v0.Visuals = function(_) --[[ Line: 189 ]] --[[ Name: Visuals ]]
    -- upvalues: l_Texture_0 (copy), l_Color3_0 (copy)
    return script.BombColor.Value, l_Texture_0, l_Color3_0;
end;
return v0;
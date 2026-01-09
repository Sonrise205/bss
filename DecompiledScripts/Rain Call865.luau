local v2 = {
    Validate = function(v0) --[[ Line: 8 ]] --[[ Name: Validate ]]
        return v0.Type == "Rain Call";
    end, 
    Sound = function(_) --[[ Line: 14 ]] --[[ Name: Sound ]]
        return nil;
    end
};
local v3 = {
    ["Dandelion Field"] = {
        ["Sunflower Field"] = 1, 
        ["Mushroom Field"] = 1, 
        ["Clover Field"] = 1, 
        ["Blue Flower Field"] = 0.5, 
        ["Spider Field"] = 0.25
    }, 
    ["Sunflower Field"] = {
        ["Coconut Field"] = 2, 
        ["Dandelion Field"] = 1, 
        ["Rose Field"] = 1, 
        ["Mushroom Field"] = 1, 
        ["Clover Field"] = 0.25
    }, 
    ["Mushroom Field"] = {
        ["Strawberry Field"] = 1, 
        ["Spider Field"] = 1, 
        ["Sunflower Field"] = 0.25, 
        ["Dandelion Field"] = 0.25
    }, 
    ["Clover Field"] = {
        ["Dandelion Field"] = 1, 
        ["Blue Flower Field"] = 1, 
        ["Bamboo Field"] = 1, 
        ["Spider Field"] = 0.25, 
        ["Pineapple Patch"] = 0.125
    }, 
    ["Blue Flower Field"] = {
        ["Bamboo Field"] = 2, 
        ["Clover Field"] = 2, 
        ["Dandelion Field"] = 1, 
        ["Spider Field"] = 0.125
    }, 
    ["Bamboo Field"] = {
        ["Spider Field"] = 1, 
        ["Pineapple Patch"] = 1, 
        ["Blue Flower Field"] = 1, 
        ["Strawberry Field"] = 0.25, 
        ["Stump Field"] = 0.125
    }, 
    ["Spider Field"] = {
        ["Bamboo Field"] = 1, 
        ["Strawberry Field"] = 1, 
        ["Mushroom Field"] = 1, 
        ["Cactus Field"] = 0.5, 
        ["Dandelion Field"] = 0.5
    }, 
    ["Pineapple Patch"] = {
        ["Stump Field"] = 1, 
        ["Bamboo Field"] = 1, 
        ["Mountain Top Field"] = 1, 
        ["Clover Field"] = 1
    }, 
    ["Stump Field"] = {
        ["Pineapple Patch"] = 1, 
        ["Clover Field"] = 1, 
        ["Mountain Top Field"] = 0.5
    }, 
    ["Strawberry Field"] = {
        ["Cactus Field"] = 1, 
        ["Spider Field"] = 1, 
        ["Rose Field"] = 0.5, 
        ["Sunflower Field"] = 0.5, 
        ["Mushroom Field"] = 0.5, 
        ["Dandelion Field"] = 0.5
    }, 
    ["Cactus Field"] = {
        ["Pumpkin Patch"] = 1, 
        ["Pine Tree Forest"] = 1, 
        ["Strawberry Field"] = 1, 
        ["Mountain Top Field"] = 0.25
    }, 
    ["Pumpkin Patch"] = {
        ["Mountain Top Field"] = 0.5, 
        ["Pine Tree Forest"] = 1, 
        ["Cactus Field"] = 1
    }, 
    ["Pine Tree Forest"] = {
        ["Rose Field"] = 1, 
        ["Pumpkin Patch"] = 1, 
        ["Cactus Field"] = 0.5, 
        ["Mountain Top Field"] = 0.25
    }, 
    ["Mountain Top Field"] = {
        ["Stump Field"] = 1, 
        ["Clover Field"] = 1, 
        ["Pine Tree Forest"] = 1, 
        ["Coconut Field"] = 0.5, 
        ["Cactus Field"] = 0.25, 
        ["Pepper Patch"] = 0.25
    }, 
    ["Ant Field"] = {
        ["Dandelion Field"] = 1, 
        ["Clover Field"] = 1
    }, 
    ["Rose Field"] = {
        ["Sunflower Field"] = 1, 
        ["Pine Tree Forest"] = 1, 
        ["Coconut Field"] = 1, 
        ["Mushroom Field"] = 0.5
    }, 
    ["Coconut Field"] = {
        ["Pepper Patch"] = 1, 
        ["Sunflower Field"] = 1, 
        ["Rose Field"] = 0.5, 
        ["Dandelion Field"] = 0.5
    }, 
    ["Pepper Patch"] = {
        ["Coconut Field"] = 1, 
        ["Sunflower Field"] = 0.5, 
        ["Rose Field"] = 0.25
    }
};
for v4, v5 in pairs(v3) do
    for v6, _ in pairs(v3) do
        if v4 ~= v6 and v6 ~= "Ant Field" and not v5[v6] then
            v5[v6] = 0.125;
        end;
    end;
end;
v2.Effect = function(v8, v9) --[[ Line: 297 ]] --[[ Name: Effect ]]
    -- upvalues: v3 (copy)
    local v10 = require(game.ServerStorage.FlowerTools);
    local v11 = require(game.ServerStorage.CloudManager);
    local v12 = require(game.ServerStorage.PlayerTools);
    local v13 = v10:PosToZone(v8.Pos, 15);
    if not v13 then
        return;
    else
        local v14 = v3[v13.Name];
        if not v14 then
            return;
        elseif not v8.Bee or not v8.Bee.File then
            return;
        else
            local l_Bee_0 = v8.Bee;
            local l_Player_0 = v9.Player;
            local l_Lvl_0 = l_Bee_0.File.Lvl;
            local v18 = v12.GetPosition(l_Player_0);
            if not v18 then
                return;
            else
                spawn(function() --[[ Line: 333 ]]
                    -- upvalues: l_Lvl_0 (copy), v10 (copy), v12 (copy), v14 (copy), v11 (copy), v18 (copy), l_Player_0 (copy), v8 (copy)
                    local v19 = 60 + (l_Lvl_0 - 1) * 10;
                    local _ = v10:GetZonesByID();
                    local v21 = v12.GetPlayerFlowerZoneMap();
                    local v22 = {};
                    local v23 = {};
                    local v24 = {};
                    local v25 = 0;
                    for v26, v27 in pairs(v14) do
                        local l_v10_Zone_0 = v10:GetZone(v26);
                        if l_v10_Zone_0 and not l_v10_Zone_0.Challenge and l_v10_Zone_0.Name ~= "Hub Field" and v11.NumCloudsInZone(l_v10_Zone_0) < 6 then
                            local l_v27_0 = v27;
                            local v30 = {};
                            for v31, v32 in pairs(v21) do
                                if v32.Name == v26 then
                                    table.insert(v30, v31);
                                end;
                            end;
                            if #v30 > 0 then
                                v24[v26] = v30;
                                l_v27_0 = math.max(1, l_v27_0 * 4);
                            end;
                            v23[v26] = l_v27_0;
                            v25 = v25 + l_v27_0;
                            table.insert(v22, l_v10_Zone_0);
                        end;
                    end;
                    if #v22 <= 0 then
                        return;
                    else
                        local v33 = math.random() * v25;
                        local v34 = nil;
                        for _, v36 in ipairs(v22) do
                            v33 = v33 - v23[v36.Name];
                            if v33 <= 0 then
                                v34 = v36;
                                break;
                            end;
                        end;
                        local v37 = v34.VectorPos(0.25 + math.random() * 0.5, 0.25 + math.random() * 0.5);
                        v11.Create("Drizzle", v37, v19);
                        local v38 = script.Gust:Clone();
                        local l_Unit_0 = (v18 - v37).Unit;
                        v38.CFrame = CFrame.new(v18 + Vector3.new(0, 4, 0, 0) + l_Unit_0 * 10, v37);
                        v38.Parent = game.Workspace.Particles;
                        require(game.ServerStorage.SoundTools).Play(script.GustSound:Clone(), v18, 4);
                        local v40 = game:GetService("TweenService"):Create(v38, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Position = v37
                        });
                        v40:Play();
                        v12.Alert(l_Player_0, "\240\159\140\167\239\184\143 Windy Bee summoned a Cloud in the " .. v34.Name .. " \240\159\140\167\239\184\143", "White", true);
                        if v24[v34.Name] then
                            for _, v42 in ipairs(v24[v34.Name]) do
                                v12.Alert(v42, "\240\159\140\167\239\184\143 " .. l_Player_0.Name .. "'s Windy Bee summoned a Cloud in this field \240\159\140\167\239\184\143", "White", true);
                            end;
                        end;
                        wait(0.3);
                        local l_Sound_0 = Instance.new("Sound");
                        l_Sound_0.SoundId = "rbxassetid://3175780163";
                        l_Sound_0.Volume = 2;
                        require(game.ServerStorage.SoundTools).Play(l_Sound_0, v8.Pos, 6);
                        wait(1.7);
                        v38:Destroy();
                        v40:Destroy();
                        return;
                    end;
                end);
                return;
            end;
        end;
    end;
end;
v2.Description = function(_) --[[ Line: 463 ]] --[[ Name: Description ]]
    return "";
end;
v2.Visuals = function(_) --[[ Line: 469 ]] --[[ Name: Visuals ]]
    local l_Icon_0 = script.Icon;
    return Color3.fromRGB(159, 177, 197), l_Icon_0.Texture, Color3.fromRGB(255, 255, 255), false;
end;
return v2;
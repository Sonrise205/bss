local v2 = {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return v0.Type == "Impale";
    end, 
    Sound = function(_) --[[ Line: 11 ]] --[[ Name: Sound ]]
        return nil;
    end
};
local v3 = Color3.fromRGB(255, 255, 111);
local function v40(v4, v5) --[[ Line: 23 ]] --[[ Name: privateEffect ]]
    -- upvalues: v3 (copy)
    if not v4.Bee or not v4.Bee.File then
        return;
    else
        local l_Bee_0 = v4.Bee;
        local l_Player_0 = v5.Player;
        local l_Lvl_0 = l_Bee_0.File.Lvl;
        local v9 = require(game.ReplicatedStorage.BeeStats).HasTrait(l_Bee_0.File, "Gifted");
        local v10 = require(game.ServerStorage.PlayerSnapshots);
        local v11 = require(game.ServerStorage.MonsterManager);
        local v12 = require(game.ServerStorage.BeeTools);
        local v13 = require(game.ServerStorage.PlayerTools).GetStatMod(v5, "ImpaleDamageMultiplier") or 1;
        local v14 = v12.GetAttack(l_Bee_0);
        local v15 = v14 * 2;
        local v16 = {};
        local v17 = 0;
        local v18 = if v9 then l_Lvl_0 + 1 else l_Lvl_0;
        local v19 = 50 + 50 * l_Lvl_0;
        local v20 = require(game.ReplicatedStorage.Collectibles);
        require(game.ServerStorage.SoundTools).Play(script.Sound:Clone(), v4.Pos, 8);
        local function v35(v21, _) --[[ Line: 71 ]] --[[ Name: impaleEnemy ]]
            -- upvalues: v9 (copy), v3 (ref), v18 (copy), v11 (copy), l_Player_0 (copy), v15 (copy), v16 (copy), v17 (ref), v19 (copy), v20 (copy), v14 (copy), v13 (copy), v12 (copy), l_Bee_0 (copy)
            if not v21 or not v21.Parent or not v21.PrimaryPart then
                return;
            else
                local v23 = script.Thorn:Clone();
                if v9 then
                    v23.Color = v3;
                end;
                local l_Position_0 = v21:GetPrimaryPartCFrame().Position;
                v23.Position = l_Position_0 - Vector3.new(0, v23.Size.Y, 0);
                v23.Parent = game.Workspace.Particles;
                local l_Level_0 = v21:FindFirstChild("Level");
                if not l_Level_0 then
                    l_Level_0 = 1;
                else
                    l_Level_0 = l_Level_0.Value;
                end;
                if v18 < l_Level_0 and 1 / (1 + (l_Level_0 - v18)) < math.random() then
                    v11:RegisterMiss(v21, l_Player_0);
                    return;
                else
                    local v26 = false;
                    local l_v15_0 = v15;
                    local v28 = false;
                    local v29 = v16[v21];
                    if not v29 then
                        v29 = 1;
                        v17 = v17 + 1;
                        local v30 = {
                            Dur = 8, 
                            Pos = l_Position_0, 
                            Item = {
                                Category = "Honey", 
                                Amount = v19, 
                                Alert = true, 
                                Source = "Impale", 
                                BufferMsg = true
                            }, 
                            Tags = {
                                "Honey"
                            }, 
                            Targets = {
                                l_Player_0
                            }
                        };
                        v20.Make(v30);
                    else
                        v29 = v29 + 1;
                    end;
                    v16[v21] = v29;
                    local l_Humanoid_0 = v21:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_0 then
                        l_v15_0 = l_v15_0 + l_Humanoid_0.Health * 0.05;
                    end;
                    if l_v15_0 > 1000 then
                        l_v15_0 = math.pow(l_v15_0 - 1000, 0.5) + 1000;
                    end;
                    l_v15_0 = l_v15_0 * 0.05 + l_v15_0 / v29 * 0.95;
                    if l_v15_0 < v14 then
                        l_v15_0 = v14;
                    end;
                    l_v15_0 = math.floor(l_v15_0 * v13 + 0.5);
                    local v32, v33, v34 = v12.RollCrit(l_Bee_0, l_v15_0, true);
                    l_v15_0 = v32;
                    v26 = v33;
                    v28 = v34;
                    if v28 then
                        l_v15_0 = math.floor(l_v15_0 * 0.75 + 0.5);
                    end;
                    v11:Damage(v21, l_Player_0, l_v15_0, v26, nil, nil, v28);
                    return;
                end;
            end;
        end;
        local v36 = 0;
        while v36 < l_Lvl_0 do
            local l_v10_NearbyMonsters_0 = v10:GetNearbyMonsters(l_Player_0, 75, nil, true);
            if l_v10_NearbyMonsters_0 and #l_v10_NearbyMonsters_0 ~= 0 then
                for _, v39 in ipairs(l_v10_NearbyMonsters_0) do
                    v35(v39);
                    v36 = v36 + 1;
                    if l_Lvl_0 > v36 then
                        wait(math.random() * 0.1);
                    else
                        break;
                    end;
                end;
                if v36 < l_Lvl_0 then
                    wait(0.2);
                end;
            else
                break;
            end;
        end;
        return;
    end;
end;
v2.Effect = function(v41, v42) --[[ Line: 220 ]] --[[ Name: Effect ]]
    -- upvalues: v40 (copy)
    spawn(function() --[[ Line: 222 ]]
        -- upvalues: v40 (ref), v41 (copy), v42 (copy)
        v40(v41, v42);
    end);
end;
v2.Description = function(_) --[[ Line: 228 ]] --[[ Name: Description ]]
    return "";
end;
v2.Visuals = function(_) --[[ Line: 234 ]] --[[ Name: Visuals ]]
    return Color3.fromRGB(2, 2, 5), script.Icon.Texture, Color3.fromRGB(152, 211, 255);
end;
return v2;
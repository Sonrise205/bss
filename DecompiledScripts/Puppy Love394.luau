local l_TweenService_0 = game:GetService("TweenService");
local v2 = {
    Validate = function(v1) --[[ Line: 7 ]] --[[ Name: Validate ]]
        return v1.Type == "Puppy Love";
    end
};
local _ = function(_, _) --[[ Line: 22 ]] --[[ Name: trigger ]]

end;
local v6 = TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local v7 = TweenInfo.new(2.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false);
local function v18(v8, _) --[[ Line: 43 ]] --[[ Name: spawnStar ]]
    -- upvalues: l_TweenService_0 (copy), v6 (copy), v7 (copy)
    local v10 = script.Star:Clone();
    local v11 = v8 + Vector3.new(0, 4, 0, 0);
    local v12 = v11 + Vector3.new(0, 8, 0, 0);
    v10.CFrame = CFrame.new(v11);
    v10.Parent = game.Workspace.Particles;
    v10.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
    l_TweenService_0:Create(v10, v6, {
        Size = Vector3.new(4, 4, 1.5, 0)
    }):Play();
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Value = 0;
    l_NumberValue_0.Parent = v10;
    l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 70 ]]
        -- upvalues: l_NumberValue_0 (copy), v11 (copy), v12 (copy), v10 (copy)
        local l_Value_0 = l_NumberValue_0.Value;
        local v15 = l_Value_0 / 2.5;
        local v16 = CFrame.new(v11:Lerp(v12, v15));
        local v17 = l_Value_0 * 5 % 1;
        v10.CFrame = v16 * CFrame.fromEulerAnglesXYZ(0, math.rad(180 * v17), 0);
        v10.Transparency = v15 * v15;
    end);
    l_TweenService_0:Create(l_NumberValue_0, v7, {
        Value = 2.5
    }):Play();
    game:GetService("Debris"):AddItem(v10, 4);
end;
v2.Effect = function(v19, v20) --[[ Line: 137 ]] --[[ Name: Effect ]]
    -- upvalues: v18 (copy)
    v18(v19.Pos, v20.Stats);
    local l_Sound_0 = Instance.new("Sound");
    l_Sound_0.SoundId = "rbxassetid://2264533596";
    l_Sound_0.Volume = 0.5;
    require(game.ServerStorage.SoundTools).Play(l_Sound_0, v19.Pos, 3, true);
    local l_Bee_0 = v19.Bee;
    if not l_Bee_0.File then
        return;
    else
        local l_Lvl_0 = l_Bee_0.File.Lvl;
        local v24 = 60 + 20 * l_Lvl_0;
        local v25 = require(game.ServerStorage.BeeManager):BeesByOwner(v20.Player);
        local v26 = 16;
        v26 = v26 * v26;
        local v27 = {};
        local v28 = require(game.ServerStorage.BeeStatsManager);
        for _, v30 in ipairs(v25) do
            local l_Position_0 = v30.Body.Position;
            local v32 = v19.Pos - l_Position_0;
            if v32:Dot(v32) <= v26 then
                table.insert(v27, v30);
            end;
        end;
        if #v27 > 0 then
            v27 = require(game.ReplicatedStorage.Shuffle)(v27);
            for v33 = 1, math.min(#v27, 10) do
                local v34 = v27[v33];
                v28.AddBond(v20.Player, v34.File, v24, false, true);
            end;
        end;
        require(game.ServerStorage.PlayerTools).ApplyBuff(v20.Player, "Puppy Love", 10 + (l_Lvl_0 - 1));
        return;
    end;
end;
v2.Description = function(_) --[[ Line: 230 ]] --[[ Name: Description ]]
    return "";
end;
v2.Visuals = function(_) --[[ Line: 236 ]] --[[ Name: Visuals ]]
    local l_Puppy_0 = game.ReplicatedStorage.BeeModels.Puppy;
    local l_FaceTexture_0 = l_Puppy_0.FaceTexture;
    local l_Texture_0 = l_FaceTexture_0.Texture;
    local l_Color3_0 = l_FaceTexture_0.Color3;
    return l_Puppy_0.Color, l_Texture_0, l_Color3_0;
end;
return v2;
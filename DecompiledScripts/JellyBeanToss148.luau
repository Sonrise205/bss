local _ = {};
local v1 = require(game.ReplicatedStorage.JellyBeanTypes);
local _ = {
    "rbxassetid://3081469216", 
    "rbxassetid://3081464022", 
    "rbxassetid://3081472818", 
    "rbxassetid://3081472987", 
    "rbxassetid://3081473780"
};
return function(v3) --[[ Line: 23 ]] --[[ Name: run ]]
    -- upvalues: v1 (copy)
    local l_Start_0 = v3.Start;
    local l_End_0 = v3.End;
    local l_Magnitude_0 = (l_End_0 - l_Start_0).Magnitude;
    local v7 = math.pow(l_Magnitude_0, 0.7) / 20 + 0.2;
    local v8 = script["Jelly Bean"]:Clone();
    v8.Position = l_Start_0;
    v8.Parent = game.Workspace.Particles;
    local v9 = v1.GetType(v3.Type);
    v8.Color = v9.Color;
    v8.Sound.SoundId = v9.Sound;
    v8.Sound:Play();
    if v9.Glow then
        v8.Sparkles.Enabled = true;
    end;
    local v10 = 0;
    local v11 = 1 / v7;
    local v12 = l_Magnitude_0 * 0.5;
    local v13 = CFrame.Angles(math.rad(math.random() * 360), 0, 0);
    local v14 = nil;
    local v15 = nil;
    local function v21(v16) --[[ Line: 65 ]] --[[ Name: onRenderStepped ]]
        -- upvalues: v10 (ref), v11 (copy), v14 (ref), v9 (copy), v8 (copy), l_Start_0 (copy), l_End_0 (copy), v15 (ref), v12 (copy), v13 (copy)
        v10 = v10 + v16;
        local v17 = v10 * v11;
        if v17 >= 0.95 then
            v14:Disconnect();
            if v9.Glow then
                v8.Transparency = 1;
                v8.Sparkles.Enabled = false;
                wait(1.2);
            end;
            v8:Destroy();
            return;
        else
            local v18 = l_Start_0:Lerp(l_End_0, v17);
            local v19 = nil;
            v19 = math.pow(if v17 < 0.5 then v17 * 2 else 1 - (v17 - 0.5) * 2, 0.125);
            if not v15 then
                v15 = v19;
                v15 = -v19;
                v19 = 0;
            else
                v19 = v19 + v15;
            end;
            local v20 = math.clamp(v19 * 2, 0, 1) * v12;
            v18 = Vector3.new(v18.X, v18.Y + v20, v18.Z);
            v8.CFrame = (CFrame.new(v18) * v13):ToWorldSpace(CFrame.Angles(0, math.rad(v10 * 360), (math.rad(v10 * 360 * 2))));
            return;
        end;
    end;
    v14 = game:GetService("RunService").RenderStepped:Connect(v21);
end;
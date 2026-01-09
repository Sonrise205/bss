local v0 = {};
local v1 = nil;
local v2 = nil;
local _ = {
    Speed = 1, 
    Intensity = 1
};
local v4 = Color3.fromRGB(255, 255, 124);
local v5 = 0;
local function _() --[[ Line: 24 ]] --[[ Name: checkReduceStrobing ]]
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
end;
local _ = function(_, v8) --[[ Line: 31 ]] --[[ Name: adjustHueSpeed ]]
    return v8;
end;
v0.Init = function() --[[ Line: 45 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("AddRainbowPart", function(v10, v11) --[[ Line: 48 ]]
        -- upvalues: v0 (ref)
        v0.AddPart(v10, v11);
    end);
    local function v14(v12) --[[ Line: 53 ]] --[[ Name: tagMakeParentRainbow ]]
        -- upvalues: v0 (ref)
        if v12.Name == "RainbowTag" then
            local l_Parent_0 = v12.Parent;
            if l_Parent_0 and l_Parent_0:IsA("BasePart") then
                print("client made sprout rainbow");
                v0.AddPart(l_Parent_0, {
                    SkipParticles = false
                });
            end;
        end;
    end;
    local l_Sprouts_0 = workspace:WaitForChild("Sprouts");
    l_Sprouts_0.DescendantAdded:Connect(v14);
    for _, v17 in ipairs(l_Sprouts_0:GetChildren()) do
        if v17:FindFirstChild("RainbowTag") then
            v0.AddPart(v17, {
                SkipParticles = false
            });
        end;
    end;
end;
v0.Update = function(v18) --[[ Line: 75 ]] --[[ Name: Update ]]
    -- upvalues: v1 (ref), v5 (ref), v4 (copy), v2 (ref)
    if not v1 then
        return;
    else
        local l_v5_0 = v5;
        local v20 = script.AnimSpeed.Value * v18;
        if require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false) then
            v20 = v20 * 0.2;
        end;
        v5 = (v5 + v20) % 1;
        local l_Value_0 = script.Intensity.Value;
        l_v5_0 = Color3.fromHSV(v5, l_Value_0, l_Value_0);
        l_v5_0 = v4:Lerp(l_v5_0, 0.9);
        local v22 = 0;
        for v23, _ in pairs(v1) do
            v23.Color = l_v5_0;
            v22 = v22 + 1;
        end;
        if v22 <= 0 then
            v1 = nil;
            v2:Disconnect();
        end;
        return;
    end;
end;
v0.AddPart = function(v25, v26) --[[ Line: 119 ]] --[[ Name: AddPart ]]
    -- upvalues: v1 (ref), v2 (ref), v0 (copy)
    if v1 == nil then
        v1 = {};
        v2 = game:GetService("RunService").RenderStepped:Connect(v0.Update);
    elseif v1[v25] then
        return;
    end;
    v1[v25] = v26 or {};
    if not v26 or not v26.SkipParticles then
        for _, v28 in ipairs(script.Particles:GetChildren()) do
            v28:Clone().Parent = v25;
        end;
    end;
    v25.Destroying:Connect(function() --[[ Line: 139 ]]
        -- upvalues: v0 (ref), v25 (copy)
        v0.RemovePart(v25);
    end);
end;
v0.RemovePart = function(v29) --[[ Line: 145 ]] --[[ Name: RemovePart ]]
    -- upvalues: v1 (ref)
    if not v1 then
        return;
    else
        v1[v29] = nil;
        return;
    end;
end;
return v0;